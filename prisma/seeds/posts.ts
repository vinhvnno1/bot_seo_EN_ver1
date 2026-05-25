import { PrismaClient } from '../generated/prisma';


export async function seedPosts(prisma: PrismaClient) {
    // Get a master category to assign to posts
    const masterCategory = await prisma.masterCategory.findFirst({
        where: { slug: 'ai-trends', locale: 'en' }
    });

    if (!masterCategory) {
        console.error('Master category not found. Skipping posts seeding.');
        return;
    }

    const posts = [
        {
            title: 'The Future of AI in 2026',
            slug: 'future-of-ai-2026',
            content: 'Artificial Intelligence is evolving at an unprecedented pace...',
            excerpt: 'A look into how AI will shape our world in the coming years.',
            status: 'PUBLISHED',
            masterCategoryId: masterCategory.id,
        },
        {
            title: 'Top 10 AI Productivity Tools',
            slug: 'top-10-ai-productivity-tools',
            content: 'In this article, we explore the top 10 AI tools that can boost your productivity...',
            excerpt: 'Boost your workflow with these amazing AI tools.',
            status: 'PUBLISHED',
            masterCategoryId: masterCategory.id,
        },
    ];

    for (const post of posts) {
        await prisma.aINews.upsert({
            where: { slug_locale: { slug: post.slug, locale: 'en' } },
            update: post as any,
            create: {
                ...post,
                locale: 'en',
            } as any,
        });
    }

    console.log('Blog posts seeded.');
}
