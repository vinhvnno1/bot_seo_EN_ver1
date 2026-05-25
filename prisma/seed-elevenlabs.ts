import 'dotenv/config';
import { PrismaClient } from './generated/prisma';
import { PrismaPg } from '@prisma/adapter-pg';
import { Pool } from 'pg';

const connectionString = process.env.DATABASE_URL as string;
const pool = new Pool({ connectionString });
const adapter = new PrismaPg(pool as any);
const prisma = new PrismaClient({ adapter }) as any;

const toolSlug = 'elevenlabs';

const fakeReviews = [
    { rating: 5, comment: "Absolutely incredible voice generation. The output is indistinguishable from real humans. Very useful for my podcast and video translations." },
    { rating: 5, comment: "I've tried many TTS tools, but ElevenLabs is on another level. The emotion and intonation are perfect. Highly recommended." },
    { rating: 4, comment: "Great tool with a lot of features. The API is super easy to use which allowed me to integrate voice straight into my apps." },
    { rating: 5, comment: "Voice cloning is surprisingly accurate! It only required a short sample to get my digital voice twin running." },
    { rating: 5, comment: "Very natural voices. It saves us thousands of dollars a month on voice actors and dubbing work. 10/10." },
    { rating: 4, comment: "The quality is amazing, but the pricing gets steep if you produce audiobooks daily. Still, totally worth the investment." },
    { rating: 5, comment: "Their Multilingual v2 model is a game changer for localizing my YouTube videos. The voice characteristics are perfectly preserved across languages." },
    { rating: 5, comment: "Mind-blowing technology. The speed of the new Flash model makes it viable for my real-time ChatGPT integrations." },
    { rating: 4, comment: "Almost flawless. Sometimes it mispronounces very niche acronyms, but tweaking the phonetic spelling usually fixes it." },
    { rating: 5, comment: "Best TTS on the market right now. Nothing else comes close to the dynamic range of emotions you can get from ElevenLabs." },
    { rating: 5, comment: "I cloned my own voice to narrate videos when I have a sore throat. No one even noticed!" },
    { rating: 4, comment: "Great UI, solid API. Eagerly waiting for even more customization options over the generated inflections." },
    { rating: 5, comment: "The sound effects generator is a surprisingly fun and useful addition. Highly recommend the Creator plan." },
    { rating: 5, comment: "Flawless tool. Replaced our entire dubbing pipeline with ElevenLabs. ROI was evident on day one." },
    { rating: 5, comment: "The gold standard. Voice actors are truly becoming a luxury rather than a necessity thanks to this." }
];

const realUserProfiles = [
    { name: "Michael Davis", email: "mdavis88@gmail.com" },
    { name: "Sarah Johnson", email: "sarah.j.92@hotmail.com" },
    { name: "Chris Wilson", email: "chriswilson_dev@yahoo.com" },
    { name: "Emily Thompson", email: "emily.thompson@gmail.com" },
    { name: "Jessica Taylor", email: "jtaylor_creative@outlook.com" },
    { name: "David Anderson", email: "danderson1990@gmail.com" },
    { name: "James Moore", email: "jamesmoore.audio@gmail.com" },
    { name: "Anna White", email: "annawhite94@yahoo.com" },
    { name: "Daniel Lee", email: "daniel.lee.1988@gmail.com" },
    { name: "Rachel Harris", email: "rachelharris7@hotmail.com" },
    { name: "Kevin Martinez", email: "kevin.martinez@outlook.com" },
    { name: "Laura Clark", email: "lauraclark.media@gmail.com" },
    { name: "Brian Lewis", email: "brian.lewis_85@yahoo.com" },
    { name: "Amy Robinson", email: "amyrobinson_studio@gmail.com" },
    { name: "Mark Walker", email: "markwalker.tech@gmail.com" }
];

async function main() {
    console.log(`Starting to seed reviews for tool: ${toolSlug}`);

    // 1. Find the tool
    const tool = await prisma.tool.findUnique({
        where: { slug: toolSlug }
    });

    if (!tool) {
        console.error(`Tool with slug '${toolSlug}' not found! Please import or create the tool first.`);
        return;
    }

    console.log(`Found tool: ${tool.id}`);

    // 2. We need realistic users to insert distinct reviews
    const usersToUse = [];
    let existingUsers = await prisma.user.findMany({ take: fakeReviews.length });
    usersToUse.push(...existingUsers);

    const neededUsers = fakeReviews.length - usersToUse.length;
    for (let i = 0; i < neededUsers; i++) {
        const profile = realUserProfiles[i % realUserProfiles.length];
        
        const dummyUser = await prisma.user.upsert({
            where: { email: profile.email },
            update: { name: profile.name },
            create: {
                name: profile.name,
                email: profile.email,
                password: 'hashPasswordPlaceholder',
                emailVerified: true
            }
        });
        usersToUse.push(dummyUser);
    }

    // 3. Upsert Reviews (Using 'en' as default)
    let successCount = 0;
    for (let i = 0; i < fakeReviews.length; i++) {
        const review = fakeReviews[i];
        const user = usersToUse[i];

        await prisma.review.upsert({
            where: {
                userId_toolId: {
                    userId: user.id,
                    toolId: tool.id
                }
            },
            update: {
                rating: review.rating,
                comment: review.comment,
                isVerified: true,
                locale: 'en'
            },
            create: {
                rating: review.rating,
                comment: review.comment,
                userId: user.id,
                toolId: tool.id,
                isVerified: true,
                locale: 'en',
                createdAt: new Date(Date.now() - Math.floor(Math.random() * 30) * 24 * 60 * 60 * 1000)
            }
        });
        successCount++;
    }

    // 4. Update the Tool's average rating
    const allReviews = await prisma.review.findMany({
        where: { toolId: tool.id }
    });
    
    if (allReviews.length > 0) {
        const totalRating = allReviews.reduce((sum: number, rev: any) => sum + rev.rating, 0);
        const avgRating = totalRating / allReviews.length;

        await prisma.tool.update({
            where: { id: tool.id },
            data: {
                averageRating: Number(avgRating.toFixed(1)),
                reviewCount: allReviews.length,
                reviewScore: Number(avgRating.toFixed(1)),
                ratingCount: allReviews.length
            }
        });
        console.log(`Updated tool stats: ${allReviews.length} reviews, ${avgRating.toFixed(1)} average rating.`);
    }

    console.log(`Successfully seeded ${successCount} reviews for tool slug: ${toolSlug}.`);
}

main()
    .catch((e) => {
        console.error('Seed failed:', e);
        process.exit(1);
    })
    .finally(async () => {
        await prisma.$disconnect();
    });
