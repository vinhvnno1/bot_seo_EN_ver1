export async function seedSubmissions(prisma: any) {
    console.log('Seeding fake submissions...');

    const user = await prisma.user.findFirst();
    if (!user) {
        console.warn('No user found, skip seeding submissions');
        return;
    }

    const testSubmissions = [
        {
            userId: user.id,
            type: 'GUEST_POST',
            status: 'PENDING',
            paymentStatus: 'PAID',
            toolName: 'How AI is changing SEO',
            toolDescription: 'A deep dive into AI-driven SEO strategies for 2026.',
            toolCategory: 'GUEST_POST',
            toolUrl: 'https://topai.io/blog/ai-seo',
            businessDetails: { type: 'ARTICLE_POST' }
        },
        {
            userId: user.id,
            type: 'SUBMIT',
            status: 'PENDING',
            paymentStatus: 'UNPAID',
            toolName: 'New Cool AI',
            toolDescription: 'An awesome new AI tool.',
            toolUrl: 'https://cool-ai.io',
            toolCategory: 'image-generation',
        },
        {
            userId: user.id,
            type: 'ADVERTISE',
            status: 'PENDING',
            paymentStatus: 'PAID',
            toolName: 'Featured AI Service',
            toolDescription: 'Campaign for homepage spotlight.',
            toolUrl: 'https://featured-ai.com',
            toolCategory: 'OTHER',
            advertiseDetails: {
                duration: 30,
                placement: 'HOMEPAGE_SPOTLIGHT'
            }
        },
        {
            userId: user.id,
            type: 'UPDATE_AI',
            status: 'PENDING',
            paymentStatus: 'PAID',
            toolName: 'Existing AI',
            toolDescription: 'Needs updating to v2.0 feature descriptions.',
            toolUrl: 'https://existing-ai.io',
            toolCategory: 'text-generation',
        }
    ];

    for (const sub of testSubmissions) {
        await prisma.submission.create({
            data: sub as any
        });
    }

    console.log('✔ Submissions seeded');
}
