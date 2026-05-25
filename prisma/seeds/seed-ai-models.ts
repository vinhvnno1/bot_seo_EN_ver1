/**
 * Seed script: AI Models
 * Run with: npx tsx prisma/seed-ai-models.ts
 */
import 'dotenv/config';
import { PrismaClient } from '../generated/prisma';
import { PrismaPg } from '@prisma/adapter-pg';
import { Pool } from 'pg';

const pool = new Pool({ connectionString: process.env.DATABASE_URL! });
const adapter = new PrismaPg(pool as any);
const prisma = new PrismaClient({ adapter });

const AI_MODELS = [
  {
    slug: 'gpt-4o',
    name: 'GPT-4o',
    provider: 'OpenAI',
    description: 'OpenAI\'s most capable multimodal model, combining text, vision, and audio understanding in a single model.',
    architecture: 'Transformer (Multimodal)',
    contextWindow: 128000,
    parameters: '~200B (estimated)',
    releaseDate: new Date('2024-05-13'),
    costPer1kTokens: 0.005,
    website: 'https://openai.com/gpt-4o',
    isPublished: true,
  },
  {
    slug: 'gpt-4-turbo',
    name: 'GPT-4 Turbo',
    provider: 'OpenAI',
    description: 'A powerful and affordable version of GPT-4 with a 128K context window and knowledge cutoff of April 2024.',
    architecture: 'Transformer',
    contextWindow: 128000,
    parameters: '~1.8T (estimated)',
    releaseDate: new Date('2024-04-09'),
    costPer1kTokens: 0.01,
    website: 'https://openai.com/gpt-4',
    isPublished: true,
  },
  {
    slug: 'claude-3-5-sonnet',
    name: 'Claude 3.5 Sonnet',
    provider: 'Anthropic',
    description: 'Anthropic\'s most intelligent model to date, excelling at complex reasoning, coding, and nuanced understanding.',
    architecture: 'Transformer (Constitutional AI)',
    contextWindow: 200000,
    parameters: 'Undisclosed',
    releaseDate: new Date('2024-10-22'),
    costPer1kTokens: 0.003,
    website: 'https://www.anthropic.com/claude',
    isPublished: true,
  },
  {
    slug: 'claude-3-opus',
    name: 'Claude 3 Opus',
    provider: 'Anthropic',
    description: 'Anthropic\'s most powerful model for highly complex tasks, delivering state-of-the-art performance.',
    architecture: 'Transformer (Constitutional AI)',
    contextWindow: 200000,
    parameters: 'Undisclosed',
    releaseDate: new Date('2024-03-04'),
    costPer1kTokens: 0.015,
    website: 'https://www.anthropic.com/claude',
    isPublished: true,
  },
  {
    slug: 'gemini-1-5-pro',
    name: 'Gemini 1.5 Pro',
    provider: 'Google',
    description: 'Google\'s mid-size multimodal model optimized for scaling across a wide range of tasks, with a 1M token context window.',
    architecture: 'Transformer (Multimodal MoE)',
    contextWindow: 1000000,
    parameters: 'Undisclosed',
    releaseDate: new Date('2024-02-15'),
    costPer1kTokens: 0.00125,
    website: 'https://deepmind.google/technologies/gemini/',
    isPublished: true,
  },
  {
    slug: 'gemini-2-0-flash',
    name: 'Gemini 2.0 Flash',
    provider: 'Google',
    description: 'Google\'s next-gen workhorse model — fast, efficient, and capable with multimodal support and native tool use.',
    architecture: 'Transformer (Multimodal MoE)',
    contextWindow: 1000000,
    parameters: 'Undisclosed',
    releaseDate: new Date('2025-02-05'),
    costPer1kTokens: 0.0001,
    website: 'https://deepmind.google/technologies/gemini/',
    isPublished: true,
  },
  {
    slug: 'llama-3-1-405b',
    name: 'Llama 3.1 405B',
    provider: 'Meta',
    description: 'Meta\'s largest open-source model, matching frontier closed-source models on many benchmarks.',
    architecture: 'Transformer (Decoder-only)',
    contextWindow: 128000,
    parameters: '405B',
    releaseDate: new Date('2024-07-23'),
    costPer1kTokens: null,
    website: 'https://llama.meta.com',
    isPublished: true,
  },
  {
    slug: 'llama-3-3-70b',
    name: 'Llama 3.3 70B',
    provider: 'Meta',
    description: 'Meta\'s efficient 70B open-source model offering excellent performance-to-cost ratio for most tasks.',
    architecture: 'Transformer (Decoder-only)',
    contextWindow: 128000,
    parameters: '70B',
    releaseDate: new Date('2024-12-06'),
    costPer1kTokens: null,
    website: 'https://llama.meta.com',
    isPublished: true,
  },
  {
    slug: 'mistral-large-2',
    name: 'Mistral Large 2',
    provider: 'Mistral AI',
    description: 'Mistral\'s frontier model with top-tier reasoning abilities, natively multilingual and code-capable.',
    architecture: 'Transformer (Decoder-only)',
    contextWindow: 128000,
    parameters: '123B',
    releaseDate: new Date('2024-07-24'),
    costPer1kTokens: 0.003,
    website: 'https://mistral.ai',
    isPublished: true,
  },
  {
    slug: 'deepseek-r1',
    name: 'DeepSeek R1',
    provider: 'DeepSeek',
    description: 'DeepSeek\'s reasoning model trained with RL, achieving performance comparable to OpenAI o1 on math and coding benchmarks.',
    architecture: 'Transformer (MoE with CoT)',
    contextWindow: 128000,
    parameters: '671B (37B active)',
    releaseDate: new Date('2025-01-20'),
    costPer1kTokens: 0.00055,
    website: 'https://www.deepseek.com',
    isPublished: true,
  },
];

async function main() {
  console.log('🌱 Seeding AI Models...');
  for (const model of AI_MODELS) {
    await prisma.aIModel.upsert({
      where: { slug: model.slug },
      update: model,
      create: model,
    });
    console.log(`  ✓ ${model.name} (${model.provider})`);
  }
  console.log(`✅ Done — seeded ${AI_MODELS.length} AI models.`);
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(() => prisma.$disconnect());
