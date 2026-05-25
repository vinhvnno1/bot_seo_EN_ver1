import { PrismaClient } from '../generated/prisma';

export async function seedCategories(prisma: PrismaClient) {
    const categories = [
        { name: 'Text & Writing', handle: 'text-writing', url: '/category/text-writing' },
        { name: 'Image', handle: 'image', url: '/category/image' },
        { name: 'Video', handle: 'video', url: '/category/video' },
        { name: 'Code & IT', handle: 'code-it', url: '/category/code-it' },
        { name: 'Voice', handle: 'voice', url: '/category/voice' },
        { name: 'Business', handle: 'business', url: '/category/business' },
        { name: 'Marketing', handle: 'marketing', url: '/category/marketing' },
        { name: 'Productivity', handle: 'productivity', url: '/category/productivity' },
    ];

    for (const category of categories) {
        const { name, ...coreData } = category;
        await prisma.category.upsert({
            where: { handle: category.handle },
            update: {},
            create: {
                ...coreData,
                translations: {
                    create: {
                        locale: 'en',
                        name
                    }
                }
            },
        });
    }

    console.log('Categories seeded.');
}
