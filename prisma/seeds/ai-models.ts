import { PrismaClient } from '../generated/prisma';

export async function seedAIModels(prisma: PrismaClient) {
    const aiModels = [
        {
            name: 'GPT-4o',
            slug: 'gpt-4o',
            provider: 'OpenAI',
            description: 'The latest flagship model from OpenAI, offering multi-modal capabilities and high performance.',
            contextWindow: 128000,
            isPublished: true
        },
        {
            name: 'Claude 3.5 Sonnet',
            slug: 'claude-3-5-sonnet',
            provider: 'Anthropic',
            description: 'Anthropic\'s most advanced model with superior reasoning and coding abilities.',
            contextWindow: 200000,
            isPublished: true
        },
        {
            name: 'Gemini 1.5 Pro',
            slug: 'gemini-1-5-pro',
            provider: 'Google',
            description: 'Google\'s next-generation model with a massive context window and multimodal reasoning.',
            contextWindow: 2000000,
            isPublished: true
        },
        {
            name: 'Llama 3 70B',
            slug: 'llama-3-70b',
            provider: 'Meta',
            description: 'Meta\'s powerful open-weights model designed for high performance and efficiency.',
            contextWindow: 8192,
            isPublished: true
        }
    ];

    if (!(prisma as any).aIModel) {
        console.log('AIModel model not found, skipping seed.');
        return;
    }

    for (const modelData of aiModels) {
        await prisma.aIModel.upsert({
            where: { slug: modelData.slug },
            update: {
                ...modelData
            } as any,
            create: {
                ...modelData
            } as any,
        });
    }

    console.log('AI Models seeded.');
}
