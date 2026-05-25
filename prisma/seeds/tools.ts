import { PrismaClient } from '../generated/prisma';


export async function seedTools(prisma: PrismaClient) {
    const tools = [
        {
            name: 'ChatGPT',
            slug: 'chatgpt',
            description: 'ChatGPT is an AI-powered chatbot developed by OpenAI based on large language models.',
            website: 'https://chat.openai.com',
            monthlyTraffic: '1.8B',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Text & Writing', handle: 'text-writing' }],
            tags: ['Chatbot', 'AI Assistant', 'Language Model'],
        },
        {
            name: 'Jasper AI',
            slug: 'jasper-ai',
            description: 'Jasper is an AI content platform that helps you create high-quality content 10X faster.',
            website: 'https://www.jasper.ai',
            monthlyTraffic: '1.3M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Text & Writing', handle: 'text-writing' }],
            tags: ['Content Creation', 'Writing', 'Marketing'],
        },
        {
            name: 'Synthesia',
            slug: 'synthesia',
            description: 'Synthesia is an AI video creation platform that allows you to create professional videos from text in minutes.',
            website: 'https://www.synthesia.io',
            monthlyTraffic: '2.7M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Video', handle: 'video' }],
            tags: ['Video Creation', 'AI Avatar'],
        },
        {
            name: 'Midjourney',
            slug: 'midjourney',
            description: 'Midjourney is an independent research lab exploring new mediums of thought and expanding the imaginative powers of the human species.',
            website: 'https://www.midjourney.com',
            monthlyTraffic: '4.3M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Image', handle: 'image' }],
            tags: ['Image Generation', 'Art'],
        },
        {
            name: 'Copy.ai',
            slug: 'copy-ai',
            description: 'Copy.ai is an AI-powered copywriter that generates high-quality copy for your business.',
            website: 'https://www.copy.ai',
            monthlyTraffic: '1.1M',
            status: 'PUBLISHED',
            categories: [{ name: 'Text & Writing', handle: 'text-writing' }],
            tags: ['Copywriting', 'Marketing'],
        },
        {
            name: 'Notion AI',
            slug: 'notion-ai',
            description: 'Work faster and write better with Notion’s connected AI assistant.',
            website: 'https://www.notion.so/product/ai',
            monthlyTraffic: '50M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Productivity', handle: 'productivity' }],
            tags: ['Workspace', 'Writing', 'AI Assistant'],
        },
        {
            name: 'Grammarly GO',
            slug: 'grammarly-go',
            description: 'Grammarly is your AI writing partner.',
            website: 'https://www.grammarly.com/',
            monthlyTraffic: '60M',
            status: 'PUBLISHED',
            categories: [{ name: 'Text & Writing', handle: 'text-writing' }],
            tags: ['Writing', 'Grammar'],
        },
        {
            name: 'GitHub Copilot',
            slug: 'github-copilot',
            description: 'Your AI pair programmer that empowers you to complete tasks faster.',
            website: 'https://github.com/features/copilot',
            monthlyTraffic: '30M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Code & IT', handle: 'code-it' }],
            tags: ['Coding', 'Development'],
        },
        {
            name: 'Replit Ghostwriter',
            slug: 'replit-ghostwriter',
            description: 'An AI-powered coding assistant natively integrated into Replit.',
            website: 'https://replit.com/site/ghostwriter',
            monthlyTraffic: '5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Code & IT', handle: 'code-it' }],
            tags: ['Coding', 'Development'],
        },
        {
            name: 'Runway',
            slug: 'runway',
            description: 'Advancing creativity with artificial intelligence.',
            website: 'https://runwayml.com/',
            monthlyTraffic: '4.5M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Video', handle: 'video' }],
            tags: ['Video Editing', 'Generation'],
        },
        {
            name: 'ElevenLabs',
            slug: 'elevenlabs',
            description: 'The most realistic voice AI.',
            website: 'https://elevenlabs.io/',
            monthlyTraffic: '15M',
            status: 'PUBLISHED',
            categories: [{ name: 'Voice', handle: 'voice' }],
            tags: ['Text-to-Speech', 'Voice Cloning'],
        },
        {
            name: 'Murf AI',
            slug: 'murf-ai',
            description: 'Go from text to speech with a versatile AI voice generator.',
            website: 'https://murf.ai/',
            monthlyTraffic: '2.5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Voice', handle: 'voice' }],
            tags: ['Voice', 'Audio'],
        },
        {
            name: 'Figma AI',
            slug: 'figma-ai',
            description: 'Design faster with AI native features in Figma.',
            website: 'https://www.figma.com/',
            monthlyTraffic: '45M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Image', handle: 'image' }],
            tags: ['Design', 'UI/UX'],
        },
        {
            name: 'Canva Magic Studio',
            slug: 'canva-magic-studio',
            description: 'All the power of AI, in Canva.',
            website: 'https://www.canva.com/magic/',
            monthlyTraffic: '120M',
            status: 'PUBLISHED',
            categories: [{ name: 'Image', handle: 'image' }],
            tags: ['Design', 'Graphics'],
        },
        {
            name: 'Claude',
            slug: 'claude',
            description: 'Talk to Claude, an AI assistant from Anthropic.',
            website: 'https://claude.ai/',
            monthlyTraffic: '80M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Business', handle: 'business' }],
            tags: ['Assistant', 'Chatbot'],
        },
        {
            name: 'Perplexity AI',
            slug: 'perplexity-ai',
            description: 'Unlock the power of knowledge with information discovery.',
            website: 'https://www.perplexity.ai/',
            monthlyTraffic: '40M',
            status: 'PUBLISHED',
            categories: [{ name: 'Productivity', handle: 'productivity' }],
            tags: ['Search Engine', 'Research'],
        },
        {
            name: 'Tome',
            slug: 'tome',
            description: 'The AI-powered storytelling format.',
            website: 'https://tome.app/',
            monthlyTraffic: '3.5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Business', handle: 'business' }],
            tags: ['Presentations', 'Storytelling'],
        },
        {
            name: 'Gamma',
            slug: 'gamma',
            description: 'A new medium for presenting ideas.',
            website: 'https://gamma.app/',
            monthlyTraffic: '5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Productivity', handle: 'productivity' }],
            tags: ['Presentations', 'Design'],
        },
        {
            name: 'Fireflies.ai',
            slug: 'fireflies-ai',
            description: 'Automate your meeting notes.',
            website: 'https://fireflies.ai/',
            monthlyTraffic: '2.5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Business', handle: 'business' }],
            tags: ['Meetings', 'Notes'],
        },
        {
            name: 'Otter.ai',
            slug: 'otter-ai',
            description: 'AI Meeting Assistant.',
            website: 'https://otter.ai/',
            monthlyTraffic: '5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Business', handle: 'business' }],
            tags: ['Meetings', 'Transcription'],
        },
        {
            name: 'DALL-E 3',
            slug: 'dall-e-3',
            description: 'DALL-E 3 understands significantly more nuance and detail.',
            website: 'https://openai.com/dall-e-3',
            monthlyTraffic: '20M',
            status: 'PUBLISHED',
            isFeatured: true,
            categories: [{ name: 'Image', handle: 'image' }],
            tags: ['Image Generation', 'Creative'],
        },
        {
            name: 'Stable Diffusion',
            slug: 'stable-diffusion',
            description: 'Deep learning, text-to-image model.',
            website: 'https://stability.ai/',
            monthlyTraffic: '12M',
            status: 'PUBLISHED',
            categories: [{ name: 'Image', handle: 'image' }],
            tags: ['Image Generation', 'Open Source'],
        },
        {
            name: 'Descript',
            slug: 'descript',
            description: 'There is a new way to make video and podcasts.',
            website: 'https://www.descript.com/',
            monthlyTraffic: '4.5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Video', handle: 'video' }],
            tags: ['Video Editing', 'Podcasting'],
        },
        {
            name: 'Surfer SEO',
            slug: 'surfer-seo',
            description: 'Grow your organic traffic with Surfer.',
            website: 'https://surferseo.com/',
            monthlyTraffic: '1.5M',
            status: 'PUBLISHED',
            categories: [{ name: 'Marketing', handle: 'marketing' }],
            tags: ['SEO', 'Marketing'],
        },
        {
            name: 'Writesonic',
            slug: 'writesonic',
            description: 'Best AI Writer, Copywriting & Paraphrasing Tool.',
            website: 'https://writesonic.com/',
            monthlyTraffic: '3.1M',
            status: 'PUBLISHED',
            categories: [{ name: 'Marketing', handle: 'marketing' }],
            tags: ['Copywriting', 'SEO'],
        }
    ];

    // Use the unified tool model
    const toolModel = prisma.tool;

    if (!toolModel) {
        console.log('Tool model not found, skipping seed.');
        return;
    }

    for (const toolData of tools) {
        const { categories, tags: _tags, name, description, ...rest } = toolData;

        let existing = await toolModel.findUnique({ where: { slug: toolData.slug } });

        if (existing) {
            await toolModel.update({
                where: { id: existing.id },
                data: {
                    ...rest,
                    translations: {
                        upsert: {
                            where: { toolId_locale: { toolId: existing.id, locale: 'en' } },
                            create: { locale: 'en', name, description },
                            update: { name, description }
                        }
                    },
                    categories: {
                        set: [], // Clear existing
                        connect: categories?.map(cat => ({ handle: cat.handle })) || []
                    }
                } as any,
            });
        } else {
            await toolModel.create({
                data: {
                    ...rest,
                    slug: toolData.slug,
                    translations: {
                        create: { locale: 'en', name, description }
                    },
                    categories: {
                        connect: categories?.map(cat => ({ handle: cat.handle })) || []
                    }
                } as any,
            });
        }
    }

    console.log(`Tools seeded (${tools.length} total).`);
}
