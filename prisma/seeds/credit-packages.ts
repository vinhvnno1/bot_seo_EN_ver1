import { PrismaClient } from '../generated/prisma';

export async function seedCreditPackages(prisma: PrismaClient | any) {
    console.log('Seeding Credit Packages...');

    const packages = [
        // AD credits
        { packageType: 'AD', title: 'Starter Ad Pack', credits: 50, price: 9.99, stripePriceId: 'tmp_price_ad_1', isPopular: false, isActive: true },
        { packageType: 'AD', title: 'Pro Ad Pack', credits: 150, price: 25.99, stripePriceId: 'tmp_price_ad_2', isPopular: true, isActive: true },
        
        // POST credits
        { packageType: 'POST', title: 'Standard Post', credits: 1, price: 4.99, stripePriceId: 'tmp_price_post_1', isPopular: true, isActive: true },
        { packageType: 'POST', title: 'Bulk Post Pack', credits: 5, price: 19.99, stripePriceId: 'tmp_price_post_2', isPopular: false, isActive: true },
        
        // LINK credits
        { packageType: 'LINK', title: 'Single Link', credits: 1, price: 2.99, stripePriceId: 'tmp_price_link_1', isPopular: true, isActive: true },
    ];

    for (const pkg of packages) {
        // Find existing to prevent duplicates during multiple seeds
        const exists = await prisma.creditPackage.findFirst({
            where: { title: pkg.title, packageType: pkg.packageType }
        });

        if (!exists) {
            await prisma.creditPackage.create({ data: pkg });
        }
    }

    console.log('✅ Credit Packages seeded.');
}
