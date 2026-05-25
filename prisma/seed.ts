import 'dotenv/config';
import { PrismaClient } from './generated/prisma';
import { PrismaPg } from '@prisma/adapter-pg';
import { Pool } from 'pg';
import { seedAdminSettings } from './seeds/admin';
import { seedSeo } from './seeds/seo';
import { seedUsers } from './seeds/users';
import { seedAdPlans } from './seeds/ad-plans';
import { seedUserPlans } from './seeds/user-plans';
import { seedSponsorCampaign } from './seeds/sponsor-campaign';
import { seedCreditPackages } from './seeds/credit-packages';
import { seedCategories } from './seeds/categories';
import { seedTools } from './seeds/tools';
import { seedAIModels } from './seeds/ai-models';
import { seedSubmissions } from './seeds/submissions';
import { seedSocialStats } from './seeds/social';

const connectionString = process.env.DATABASE_URL as string;
const pool = new Pool({ connectionString });
const adapter = new PrismaPg(pool as any);
const prisma = new PrismaClient({ adapter } as any);

async function main() {
    console.log('Start seeding...');

    // 1. Core System Seeds
    await seedUsers(prisma);
    await seedAdminSettings(prisma);
    await seedAdPlans(prisma);
    await seedUserPlans(prisma);
    await seedCreditPackages(prisma);

    // 1.5. Data Seeds for Testing (Only in test env or dev)
    if (process.env.APP_ENV === 'test' || process.env.DATABASE_URL?.includes('Test') || process.env.NODE_ENV === 'development') {
        console.log('Detected TEST/DEV environment, seeding tools, categories, and AI models...');
        await seedCategories(prisma);
        await seedTools(prisma);
        await seedAIModels(prisma);
        await seedSubmissions(prisma);
        await seedSocialStats(prisma);
        await seedSponsorCampaign(prisma);
    }

    // 2. Auxiliary Seeds (News, etc.)
    // await seedNewsCategories(prisma);
    // await seedPosts(prisma);
    await seedSeo(prisma);

    // 3. Toolify Data Migration from MongoDB
    console.log('----------------------------------------');
    console.log('Starting MongoDB Data Migration (Replacing Tools/Categories seeds)');
    console.log('----------------------------------------');
    try {
        // Execute the import script in a child process to isolate context
        // execSync('npx tsx scripts/import-mongodb-data.ts', {
        //     stdio: 'inherit',
        //     cwd: process.cwd(),
        //     env: process.env // Pass environment variables including DATABASE_URL
        // });
    } catch (e) {
        console.error('MongoDB Import Failed. Please check the logs above.');
        // We exit with error to signal failure to CI/CD or user
        process.exit(1);
    }

    console.log('Seeding finished.');
}

main()
    .catch((e) => {
        console.error(e);
        process.exit(1);
    })
    .finally(async () => {
        await prisma.$disconnect();
    });
