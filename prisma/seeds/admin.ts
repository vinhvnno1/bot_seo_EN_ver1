import { PrismaClient } from '../generated/prisma';

export async function seedAdminSettings(prisma: PrismaClient) {
    const settings = {
        pricingSubmit: 0,
        pricingAdvertise: 99,
        pricingGuestPost: 149,
        pricingUpdateAI: 49,
        currency: 'USD',
        paymentMethods: [
            { id: 'paypal', name: 'PayPal', enabled: true },
            { id: 'stripe', name: 'Stripe', enabled: true },
        ],
        siteSettings: {
            name: 'TopAICollection',
            title: 'TopAICollection - Best AI Tools Directory',
            description: 'Discover the best AI tools and websites.',
            contactEmail: 'contact@topaicollection.com',
            advertiseClickPackages: [
                { clicks: 500, price: 100 },
                { clicks: 1000, price: 180 },
                { clicks: 5000, price: 800 },
                { clicks: 10000, price: 1400 },
                { clicks: 20000, price: 2500 },
                { clicks: 50000, price: 5000 },
            ],
            adWeights: {
                cpc: 0.33,
                cpv: 0.33,
                cpm: 0.34
            },
        },
        footerData: {
            about: 'TopAICollection is the largest directory of AI tools on the web.',
            socialLinks: [
                { platform: 'Twitter', url: 'https://twitter.com/topaicollection' },
                { platform: 'Facebook', url: 'https://facebook.com/topaicollection' },
            ],
        },
        legalPages: [
            { slug: 'privacy', title: 'Privacy Policy' },
            { slug: 'terms', title: 'Terms of Service' },
        ],
    };

    await prisma.adminSettings.upsert({
        where: { id: 'default-settings' },
        update: settings,
        create: {
            id: 'default-settings',
            ...settings,
        },
    });

    console.log('Admin settings seeded.');
}
