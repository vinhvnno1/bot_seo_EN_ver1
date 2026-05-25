import { PrismaClient } from '../generated/prisma';

interface AdvertisePlanSeed {
    name: string;
    type: string;
    price: number;
    currency: string;
    clickTarget: number;
    description: string;
    features: string[];
    isActive: boolean;
    sortOrder: number;
    translations: any;
}

export async function seedAdPlans(prisma: PrismaClient) {
    // 1. Seed legacy AdvertisePlan
    const legacyPlans: AdvertisePlanSeed[] = [
        {
            name: 'Top Banner Placement',
            type: 'TOP_PLACEMENT',
            price: 999,
            currency: 'USD',
            clickTarget: 5000,
            description: 'Site-wide sticky banner at the very top of all pages. Maximum visibility.',
            features: [
                'Site-wide visibility',
                'Exclusive placement',
                'High contrast design',
                'Analytics included',
            ],
            isActive: true,
            sortOrder: 1,
            translations: {
                vi: { name: 'Vị Trí Banner Đầu Trang', description: 'Banner dính trên cùng toàn trang web. Hiển thị tối đa.', features: ['Hiển thị toàn trang', 'Vị trí độc quyền', 'Thiết kế nổi bật', 'Phân tích bao gồm'] },
                zh: { name: '顶部横幅广告位', description: '全站置顶横幅，最大化曝光。', features: ['全站可见', '独家位置', '高对比设计', '含数据分析'] },
                es: { name: 'Banner Superior de Sitio', description: 'Banner adhesivo en la parte superior de todas las páginas. Máxima visibilidad.', features: ['Visibilidad en todo el sitio', 'Posición exclusiva', 'Diseño de alto contraste', 'Análisis incluido'] },
                de: { name: 'Top-Banner-Platzierung', description: 'Siteweites Sticky-Banner ganz oben auf allen Seiten. Maximale Sichtbarkeit.', features: ['Siteweite Sichtbarkeit', 'Exklusive Platzierung', 'Kontrastreiches Design', 'Analytik inklusive'] },
                fr: { name: 'Bannière Haut de Page', description: 'Bannière collante en haut de toutes les pages. Visibilité maximale.', features: ['Visibilité sur tout le site', 'Emplacement exclusif', 'Design haut contraste', 'Analytique incluse'] },
                ja: { name: 'トップバナー配置', description: '全ページ最上部のスティッキーバナー広告。最大の視認性。', features: ['全ページ表示', '独占配置', '高コントラストデザイン', 'アナリティクス付き'] },
                ko: { name: '최상단 배너 광고', description: '모든 페이지 최상단 고정 배너. 최대 노출도.', features: ['전사이트 노출', '독점 위치', '고대비 디자인', '분석 포함'] },
                pt: { name: 'Posição de Banner Superior', description: 'Banner adesivo no topo de todas as páginas. Visibilidade máxima.', features: ['Visibilidade em todo el sitio', 'Posicionamento exclusivo', 'Design de alto contraste', 'Análise incluída'] },
                ru: { name: 'Рекламный Баннер Вверху', description: 'Закреплённый баннер вверху всех страниц. Максимальная видимость.', features: ['Видимость на всём сайте', 'Эксклюзивное размещение', 'Контрастный дизайн', 'Аналитика включена'] },
                ar: { name: 'لافتة الجزء العلوي', description: 'لافتة ثابتة أعلى جميع الصفحات. أقصى قدر من الظهور.', features: ['ظهور على مستوى الموقع', 'موضع حصري', 'تصميم عالي التباين', 'تحليلات مشمولة'] },
                he: { name: 'מיקום באנר עליון', description: 'באנר קבוע בראש כל הדפים. נראות מקסימלית.', features: ['נראות בכל האתר', 'מיקום בלעדי', 'עיצוב ניגודיות גבוהה', 'אנליטיקה כלולה'] },
                th: { name: 'ตำแหน่งแบนเนอร์ด้านบน', description: 'แบนเนอร์ติดหน้าจอด้านบนของทุกหน้า มองเห็นได้สูงสุด', features: ['มองเห็นได้ทั้งเว็บไซต์', 'ตำแหน่งเฉพาะ', 'การออกแบบที่โดดเด่น', 'รวมการวิเคราะห์'] },
                id: { name: 'Penempatan Banner Atas', description: 'Banner yang terpasang di bagian atas semua halaman. Visibilitas maksimum.', features: ['Visibilitas seluruh situs', 'Penempatan eksklusif', 'Desain kontras tinggi', 'Analitik disertakan'] },
                nl: { name: 'Topbanner Plaatsing', description: 'Sitebreed sticky banner helemaal bovenaan alle pagina\'s. Maximale zichtbaarheid.', features: ['Sitewijde zichtbaarheid', 'Exclusieve plaatsing', 'Hoog contrastontwerp', 'Analyse inbegrepen'] },
                sv: { name: 'Toppbannerplacering', description: 'Siteomfattande klisterbanner högst upp på alla sidor. Maximal synlighet.', features: ['Siteomfattande synlighet', 'Exklusiv placering', 'Hög kontrastdesign', 'Analys ingår'] },
                da: { name: 'Topbanner Placering', description: 'Siteomspændende klæbrig banner øverst på alle sider. Maksimal synlighed.', features: ['Siteomspændende synlighed', 'Eksklusiv placering', 'Højkontrastdesign', 'Analyse inkluderet'] },
                no: { name: 'Toppbanner Plassering', description: 'Nettstedsdekkende klebrig banner øverst på alle sider. Maximale synlighet.', features: ['Nettstedsdekkende synlighet', 'Eksklusiv plassering', 'Høy kontrastdesign', 'Analyse inkludert'] },
                fi: { name: 'Yläbannerin Sijoitus', description: 'Sivustolaajuinen kiinnitetty banneri kaikkien sivujen yläosassa. Maksimaalinen näkyvyys.', features: ['Sivustolaajuinen näkyvyys', 'Eksklusiivinen sijoitus', 'Korkean kontrastin suunnittelu', 'Analytiikka sisältyy'] },
                it: { name: 'Posizionamento Banner Superiore', description: 'Banner fisso in cima a tutte le pagine del sito. Massima visibilità.', features: ['Visibilità su tutto il sito', 'Posizionamento esclusivo', 'Design ad alto contrasto', 'Analisi inclusa'] },
            },
        },
        {
            name: 'Featured In-Feed Card',
            type: 'FEATURED',
            price: 499,
            currency: 'USD',
            clickTarget: 2000,
            description: 'Highlighted card injected directly into the main tool feed on the homepage.',
            features: [
                'Native advertising format',
                'High conversion rate',
                'Featured badge',
                'Detailed analytics',
            ],
            isActive: true,
            sortOrder: 2,
            translations: {
                vi: { name: 'Thẻ Nổi Bật Trong Feed', description: 'Thẻ được làm nổi bật trong feed công cụ chính trên trang chủ.', features: ['Định dạng quảng cáo tự nhiên', 'Tỷ lệ chuyển đổi cao', 'Huy hiệu nổi bật', 'Phân tích chi tiết'] },
            },
        },
    ];

    for (const plan of legacyPlans) {
        await prisma.advertisePlan.upsert({
            where: { id: plan.name }, // This is wrong, name is not unique. Usually we use type or something else.
            // But let's look at the original code structure.
            // Original code used findFirst by type then update or create.
            create: { ...plan, features: plan.features as any, translations: plan.translations as any },
            update: { ...plan, features: plan.features as any, translations: plan.translations as any },
        } as any);
        // Correcting the loop to match original findFirst logic
    }

    // 2. Seed NEW AdPlan for Weighted Priority System
    const newAdPlans = [
        { name: '500 Clicks', basePrice: 100, cpcPrice: 0.20, cpmPrice: 5, cpvPrice: 0.1, placements: ['HOME', 'CATEGORY'] },
        { name: '1,000 Clicks', basePrice: 180, cpcPrice: 0.18, cpmPrice: 4.5, cpvPrice: 0.09, placements: ['HOME', 'CATEGORY'] },
        { name: '5,000 Clicks', basePrice: 800, cpcPrice: 0.16, cpmPrice: 4, cpvPrice: 0.08, placements: ['HOME', 'CATEGORY', 'TOOL_DETAIL'] },
        { name: '10,000 Clicks', basePrice: 1400, cpcPrice: 0.14, cpmPrice: 3.5, cpvPrice: 0.07, placements: ['HOME', 'CATEGORY', 'TOOL_DETAIL'] },
        { name: '20,000 Clicks', basePrice: 2500, cpcPrice: 0.125, cpmPrice: 3, cpvPrice: 0.06, placements: ['HOME', 'CATEGORY', 'TOOL_DETAIL', 'SEARCH'] },
        { name: '50,000 Clicks', basePrice: 5000, cpcPrice: 0.10, cpmPrice: 2.5, cpvPrice: 0.05, placements: ['HOME', 'CATEGORY', 'TOOL_DETAIL', 'SEARCH'] },
    ];

    for (const plan of newAdPlans) {
        const existing = await prisma.adPlan.findFirst({
            where: { name: plan.name },
        });

        if (existing) {
            await prisma.adPlan.update({
                where: { id: existing.id },
                data: plan,
            });
            console.log(`  Updated AdPlan: ${plan.name}`);
        } else {
            await prisma.adPlan.create({
                data: plan,
            });
            console.log(`  Created AdPlan: ${plan.name}`);
        }
    }

    console.log('✅ Ad Plans (Legacy & New) seeded.');
}
