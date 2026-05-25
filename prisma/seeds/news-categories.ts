import { PrismaClient } from '../generated/prisma';

export async function seedNewsCategories(prisma: PrismaClient) {
    const masterCategories = [
        { name: 'AI Trends', slug: 'ai-trends', description: 'Latest trends in Artificial Intelligence' },
        { name: 'AI Tutorials', slug: 'ai-tutorials', description: 'Step-by-step guides for AI tools' },
    ];

    for (const cat of masterCategories) {
        await prisma.masterCategory.upsert({
            where: { slug_locale: { slug: cat.slug, locale: 'en' } },
            update: cat,
            create: {
                ...cat,
                locale: 'en',
            },
        });
    }

    console.log('News categories seeded.');
}
