"""
Gemini automation client.
Dùng persistent context để giữ session login giữa các lần chạy.
"""
import asyncio
import logging
from pathlib import Path
from playwright.async_api import async_playwright, Page, BrowserContext, TimeoutError as PWTimeout

import config

log = logging.getLogger(__name__)


class GeminiClient:
    def __init__(self, headless: bool = False):
        self.headless = headless
        self.context: BrowserContext | None = None
        self.page: Page | None = None
        self._pw = None

    # ---------------------------------------------------------
    # Lifecycle
    # ---------------------------------------------------------
    async def start(self):
        """Khởi động browser với persistent context (giữ login)."""
        self._pw = await async_playwright().start()
        user_data_dir = Path(config.BROWSER_DATA_DIR).absolute()
        user_data_dir.mkdir(exist_ok=True)

        # launch_persistent_context = lưu cookies, localStorage, session
        # giữa các lần chạy => login 1 lần dùng mãi
        self.context = await self._pw.chromium.launch_persistent_context(
            user_data_dir=str(user_data_dir),
            headless=self.headless,
            viewport={"width": 1366, "height": 800},
            locale="vi-VN",
            timezone_id="Asia/Ho_Chi_Minh",
            # Một số args giúp giảm dấu hiệu automation
            args=[
                "--disable-blink-features=AutomationControlled",
                "--no-sandbox",
            ],
        )

        # Patch navigator.webdriver = undefined (ẩn dấu hiệu Playwright)
        await self.context.add_init_script(
            "Object.defineProperty(navigator, 'webdriver', {get: () => undefined})"
        )

        self.page = self.context.pages[0] if self.context.pages else await self.context.new_page()
        log.info("Browser started with persistent context: %s", user_data_dir)

    async def stop(self):
        if self.context:
            try:
                await self.context.close()
            except Exception as e:
                log.debug("Lỗi khi đóng context: %s", e)
        if self._pw:
            try:
                await self._pw.stop()
            except Exception as e:
                log.debug("Lỗi khi dừng Playwright: %s", e)

    # ---------------------------------------------------------
    # Helpers: thử nhiều selector dự phòng
    # ---------------------------------------------------------
    async def _find_first(self, selector_list: list[str], timeout: int = 10000):
        """Thử từng selector, trả về locator đầu tiên match được."""
        for sel in selector_list:
            try:
                loc = self.page.locator(sel).first
                await loc.wait_for(state="visible", timeout=timeout)
                return loc
            except PWTimeout:
                continue
        raise PWTimeout(f"None of selectors matched: {selector_list}")

    async def _find_last(self, selector_list: list[str], timeout: int = 10000):
        """Thử từng selector, trả về locator cuối cùng match được."""
        for sel in selector_list:
            try:
                # Wait for at least one to be attached in DOM
                first_loc = self.page.locator(sel).first
                await first_loc.wait_for(state="attached", timeout=timeout)
                # Lấy tất cả và trả về cái cuối cùng
                locators = self.page.locator(sel)
                count = await locators.count()
                if count > 0:
                    last_loc = locators.nth(count - 1)
                    await last_loc.scroll_into_view_if_needed()
                    return last_loc
            except Exception:
                continue
        raise PWTimeout(f"None of selectors matched: {selector_list}")

    # ---------------------------------------------------------
    # Navigation & login
    # ---------------------------------------------------------
    async def open_gemini(self):
        """Mở Gemini. Nếu chưa login, đợi user login thủ công."""
        log.info("Navigating to %s", config.GEMINI_URL)
        await self.page.goto(config.GEMINI_URL, timeout=config.PAGE_LOAD_TIMEOUT * 1000)
        await self.page.wait_for_load_state("domcontentloaded")

        # Kiểm tra xem đã login chưa bằng cách tìm input box
        try:
            await self._find_first(config.SELECTORS["input_box"], timeout=15000)
            log.info("Đã có session login.")
            return
        except PWTimeout:
            pass

        # Chưa login -> đợi user
        print("\n" + "=" * 60)
        print("CHƯA ĐĂNG NHẬP GEMINI.")
        print("Vui lòng đăng nhập trong cửa sổ trình duyệt vừa mở.")
        print(f"Bạn có {config.LOGIN_WAIT_TIMEOUT}s. Session sẽ được lưu cho lần sau.")
        print("=" * 60 + "\n")

        await self._find_first(
            config.SELECTORS["input_box"],
            timeout=config.LOGIN_WAIT_TIMEOUT * 1000,
        )
        log.info("Login thành công. Session đã được lưu.")

    # ---------------------------------------------------------
    # Chọn model Pro
    # ---------------------------------------------------------
    async def select_model(self, model_name: str = None):
        """Chọn model từ dropdown. Tên match một phần (case-insensitive)."""
        model_name = model_name or config.MODEL_NAME
        try:
            selector_btn = await self._find_first(
                config.SELECTORS["model_selector"], timeout=10000
            )
            current = (await selector_btn.text_content() or "").strip()
            if model_name.lower() in current.lower():
                log.info("Model hiện tại đã là '%s', bỏ qua.", current)
                return

            await selector_btn.click()
            await self.page.wait_for_timeout(800)

            # Click option chứa tên model
            option = self.page.locator(
                f'button:has-text("{model_name}"), '
                f'[role="menuitem"]:has-text("{model_name}"), '
                f'[role="option"]:has-text("{model_name}")'
            ).first
            await option.click(timeout=10000)
            log.info("Đã chọn model: %s", model_name)
            await self.page.wait_for_timeout(1000)
        except Exception as e:
            log.warning("Không chọn được model '%s' (có thể đã đúng sẵn): %s", model_name, e)

    # ---------------------------------------------------------
    # Gửi prompt + đợi response xong
    # ---------------------------------------------------------
    async def send_prompt(self, prompt: str) -> str:
        """
        Gửi 1 prompt và trả về response text.
        Auto-detect xong dựa trên 2 tín hiệu:
          1. Nút Stop biến mất
          2. Nội dung response không đổi trong STABLE_REQUIRED_SECONDS
        """
        input_box = await self._find_first(config.SELECTORS["input_box"])
        await input_box.click()

        # Gõ kiểu giả lập người thật (delay nhỏ giữa các phím)
        # Với prompt dài, dùng fill rồi press 1 phím để trigger event
        if len(prompt) > 200:
            await input_box.fill(prompt)
            await self.page.wait_for_timeout(300)
        else:
            await input_box.type(prompt, delay=15)

        await self.page.wait_for_timeout(500)

        # Click send (hoặc Ctrl+Enter dự phòng)
        try:
            send_btn = await self._find_first(config.SELECTORS["send_button"], timeout=5000)
            await send_btn.click()
        except PWTimeout:
            log.info("Không thấy nút Send, dùng Ctrl+Enter.")
            await input_box.press("Control+Enter")

        log.info("Đã gửi prompt, đang đợi response...")
        return await self._wait_for_response()

    async def regenerate_response(self) -> str:
        """
        Click nút Tạo lại (Regenerate) và đợi kết quả mới.
        """
        try:
            regen_btn = await self._find_last(config.SELECTORS.get("regenerate_button", []), timeout=5000)
            await regen_btn.click(force=True)
            log.info("Đã nhấn nút Tạo lại, đang đợi response...")
            return await self._wait_for_response()
        except Exception as e:
            log.warning("Không thể nhấn nút Tạo lại (%s).", e)
            raise

    async def _wait_for_response(self) -> str:
        """
        Đợi response hoàn tất.

        Logic:
          - Đợi nút Stop xuất hiện (xác nhận đang generate)
          - Đợi nút Stop biến mất HOẶC text ổn định N giây
          - Lấy text từ response container CUỐI CÙNG
        """
        max_wait_ms = config.RESPONSE_MAX_WAIT * 1000
        start = self.page.evaluate("() => performance.now()")
        start = await start if asyncio.iscoroutine(start) else start

        # Bước 1: đợi nút Stop xuất hiện (nghĩa là đã bắt đầu generate)
        stop_btn = None
        for sel in config.SELECTORS["stop_button"]:
            try:
                stop_btn = self.page.locator(sel).first
                await stop_btn.wait_for(state="visible", timeout=15000)
                log.debug("Stop button xuất hiện -> đang generate")
                break
            except PWTimeout:
                stop_btn = None
                continue

        # Bước 2: poll đến khi xong
        last_text = ""
        stable_since: float | None = None
        elapsed = 0
        poll_ms = int(config.STABLE_CHECK_INTERVAL * 1000)

        while elapsed < max_wait_ms:
            await self.page.wait_for_timeout(poll_ms)
            elapsed += poll_ms

            # Lấy text response mới nhất
            current_text = await self._read_latest_response()

            # Check tín hiệu 1: nút Stop còn không?
            stop_visible = False
            if stop_btn:
                try:
                    stop_visible = await stop_btn.is_visible()
                except Exception:
                    stop_visible = False

            # Check tín hiệu 2: text ổn định
            if current_text and current_text == last_text:
                if stable_since is None:
                    stable_since = elapsed
                stable_for = (elapsed - stable_since) / 1000
                if stable_for >= config.STABLE_REQUIRED_SECONDS and not stop_visible:
                    log.info("Response stable %.1fs + Stop btn hidden -> DONE", stable_for)
                    return current_text
                # Nếu Stop đã ẩn mà text cũng ổn định >1.5s thì coi như xong sớm
                if not stop_visible and stable_for >= 1.5:
                    log.info("Stop btn hidden + stable %.1fs -> DONE", stable_for)
                    return current_text
            else:
                stable_since = None
                last_text = current_text

        log.warning("Hết thời gian chờ (%ds), trả về text hiện có.", config.RESPONSE_MAX_WAIT)
        return last_text

    async def _read_latest_response(self) -> str:
        """Lấy nội dung text của response container cuối cùng."""
        for sel in config.SELECTORS["response_container"]:
            try:
                containers = self.page.locator(sel)
                count = await containers.count()
                if count > 0:
                    text = await containers.nth(count - 1).inner_text()
                    if text and text.strip():
                        return text.strip()
            except Exception:
                continue
        return ""

    # ---------------------------------------------------------
    # Tạo chat mới (reset context giữa các item)
    # ---------------------------------------------------------
    async def new_chat(self):
        """Bắt đầu chat mới để mỗi item độc lập, không bị ảnh hưởng prompt trước."""
        try:
            # Cách 1: click nút "New chat"
            new_chat_btn = self.page.locator(
                'button[aria-label*="New chat" i], '
                'button[aria-label*="Trò chuyện mới" i], '
                'expandable-button[data-test-id="new-chat-button"] button'
            ).first
            await new_chat_btn.click(timeout=5000, force=True)
            await self.page.wait_for_timeout(1500)
            log.debug("Đã tạo chat mới (qua nút).")
        except Exception:
            # Cách 2: reload trang
            log.debug("Không tìm thấy nút New chat, reload trang.")
            await self.page.goto(config.GEMINI_URL)
            await self._find_first(config.SELECTORS["input_box"], timeout=30000)
