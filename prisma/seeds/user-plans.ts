import { PrismaClient } from '../generated/prisma';


export async function seedUserPlans(prisma: PrismaClient) {
    const plans = [
        {
            name: 'Free',
            slug: 'free',
            price: 0,
            currency: 'USD',
            billingCycle: 'MONTHLY',
            websiteInsightsLimit: 100,
            socialListeningLimit: 1,
            features: [
                { key: 'features.websiteInsights' },
                { key: 'features.socialListening' }
            ],
            isActive: true,
            sortOrder: 1,
        },
        {
            name: 'Professional',
            slug: 'professional',
            price: 19,
            currency: 'USD',
            billingCycle: 'MONTHLY',
            websiteInsightsLimit: 2000,
            socialListeningLimit: 20,
            features: [
                { key: 'features.websiteInsights' },
                { key: 'features.socialListening' },
                { key: 'features.prioritySupport' }
            ],
            isActive: true,
            sortOrder: 2,
        },
        {
            name: 'Professional',
            slug: 'professional-yearly',
            price: 182.4, // 19 * 12 * 0.8
            currency: 'USD',
            billingCycle: 'YEARLY',
            websiteInsightsLimit: 2000,
            socialListeningLimit: 20,
            features: [
                { key: 'features.websiteInsights' },
                { key: 'features.socialListening' },
                { key: 'features.prioritySupport' }
            ],
            isActive: true,
            sortOrder: 3,
        },
        {
            name: 'Enterprise',
            slug: 'enterprise',
            price: 99,
            currency: 'USD',
            billingCycle: 'MONTHLY',
            websiteInsightsLimit: 10000,
            socialListeningLimit: 100,
            features: [
                { key: 'features.websiteInsights' },
                { key: 'features.socialListening' },
                { key: 'features.advertising' },
                { key: 'features.premiumSupport' }
            ],
            isActive: true,
            sortOrder: 4,
        },
        {
            name: 'Enterprise',
            slug: 'enterprise-yearly',
            price: 950.4, // 99 * 12 * 0.8
            currency: 'USD',
            billingCycle: 'YEARLY',
            websiteInsightsLimit: 10000,
            socialListeningLimit: 100,
            features: [
                { key: 'features.websiteInsights' },
                { key: 'features.socialListening' },
                { key: 'features.advertising' },
                { key: 'features.premiumSupport' }
            ],
            isActive: true,
            sortOrder: 5,
        }
    ];

    for (const plan of plans) {
        await prisma.userPlan.upsert({
            where: { slug: plan.slug },
            update: plan as any,
            create: plan as any,
        });
    }

    console.log('UserPlans seeded.');
}
