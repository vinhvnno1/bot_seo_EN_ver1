import { PrismaClient } from '../generated/prisma';

export const seedSeo = async (prisma: PrismaClient) => {
    console.log('Seeding SEO data...');

    const seoData = [
        // Home Page
        {
            page: 'home',
            locale: 'en',
            title: 'Top AI Tools Collection - Best AI Tools Directory',
            description: 'Discover the best AI tools for writing, image generation, video creation, and more. Updated daily.',
            keywords: 'ai tools, artificial intelligence, generative ai, chatgpt, midjourney',
        },
        {
            page: 'home',
            locale: 'vi',
            title: 'Kho Công Cụ AI Hàng Đầu - Danh Bạ AI Tốt Nhất',
            description: 'Khám phá các công cụ AI tốt nhất cho viết lách, tạo ảnh, video và hơn thế nữa. Cập nhật hàng ngày.',
            keywords: 'công cụ ai, trí tuệ nhân tạo, ai tạo sinh, chatgpt, midjourney',
        },
        // Tools Page
        {
            page: 'tools',
            locale: 'en',
            title: 'All AI Tools - Browse 1000+ AI Apps',
            description: 'Browse our comprehensive list of AI tools. Filter by category, pricing, and features.',
            keywords: 'browse ai tools, ai apps list, free ai tools',
        },
        {
            page: 'tools',
            locale: 'vi',
            title: 'Tất Cả Công Cụ AI - Duyệt Hơn 1000 Ứng Dụng AI',
            description: 'Duyệt danh sách đầy đủ các công cụ AI của chúng tôi. Lọc theo danh mục, giá cả và tính năng.',
            keywords: 'duyệt công cụ ai, danh sách ứng dụng ai, công cụ ai miễn phí',
        },
    ];

    for (const data of seoData) {
        await prisma.seo.upsert({
            where: {
                page_locale: {
                    page: data.page,
                    locale: data.locale,
                },
            },
            update: data,
            create: data,
        });
    }

    console.log('SEO data seeded.');
};
