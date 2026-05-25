import 'dotenv/config';
import { Pool } from 'pg';
import { randomUUID } from 'crypto';

const pool = new Pool({ connectionString: process.env.DATABASE_URL as string });

const realisticReports = [
  {
    title: 'The State of Generative AI in Healthcare 2026',
    category: 'Sector Insights',
    description: 'An in-depth analysis of how generative AI is transforming clinical workflows, drug discovery, and patient interactions. Includes case studies from Top tier hospitals.',
    price: 0,
    isFree: true,
  },
  {
    title: 'LLM Cost Optimization Strategies for Enterprise',
    category: 'Market Analysis',
    description: 'A comprehensive guide to managing token costs, fine-tuning expenditures, and choosing between proprietary vs. open-source models for enterprise deployments.',
    price: 45,
    isFree: false,
  },
  {
    title: 'Future of Autonomous Agents and Multi-Agent Frameworks',
    category: 'Technology Trends',
    description: 'Exploring the capabilities of AutoGPT, BabyAGI, and multi-agent coordination frameworks. Evaluates real-world effectiveness versus hype.',
    price: 50,
    isFree: false,
  },
  {
    title: 'AI Coding Assistants: Developer Productivity Impact',
    category: 'Sector Insights',
    description: 'Analysis of coding assistants like GitHub Copilot, Cursor, and Devin. Real-world productivity gains, code quality impact, and adoption hurdles.',
    price: 30,
    isFree: false,
  },
  {
    title: 'Investment Trends in Foundation Model Startups',
    category: 'Market Analysis',
    description: 'Venture capital flow in 2025-2026 for AI infrastructure and foundation model companies. Identifies upcoming unicorns and M&A opportunities.',
    price: 0,
    isFree: true,
  },
  {
    title: 'Emerging Vision-Language Models in Retail',
    category: 'Sector Insights',
    description: 'How VLM (Vision-Language Models) are being used for inventory management, dynamic pricing, and virtual try-ons in modern e-commerce.',
    price: 40,
    isFree: false,
  },
  {
    title: 'Open Source vs Proprietary: The Great AI Divide',
    category: 'Technology Trends',
    description: 'Comparing Llama 3/4 ecosystem with GPT-4 and Gemini. TCO (Total Cost of Ownership) breakdowns and security considerations.',
    price: 35,
    isFree: false,
  },
  {
    title: 'Navigating AI Compliance and EU AI Act',
    category: 'Emerging Players',
    description: 'Actionable guidelines for AI startups and enterprises to ensure compliance with the EU AI Act, deepfake regulations, and copyright laws.',
    price: 0,
    isFree: true,
  },
  {
    title: 'Advances in Video Generation Architectures',
    category: 'Technology Trends',
    description: 'State-of-the-art overview of diffusion models in video generation. Analysis of Sora, Runway Gen-3, and Pika Labs trajectories.',
    price: 55,
    isFree: false,
  },
  {
    title: 'Generative Audio and Voice Synthesis Use Cases',
    category: 'Market Analysis',
    description: 'The market landscape for AI-generated music, podcasting, and real-time voice translation. Growth forecasts for 2026-2028.',
    price: 25,
    isFree: false,
  },
  {
    title: 'Robotics and Embodied AI 2025 Retrospective',
    category: 'Technology Trends',
    description: 'Review of humanoid robot deployments in warehouses and manufacturing. Bridging the gap between LLMs and real-world physical tasks.',
    price: 60,
    isFree: false,
  },
  {
    title: 'Retrieval-Augmented Generation (RAG) Best Practices',
    category: 'Technology Trends',
    description: 'Advanced RAG techniques including semantic chunking, hybrid search, and knowledge graph integration for preventing AI hallucinations.',
    price: 0,
    isFree: true,
  },
  {
    title: 'Small Language Models (SLMs): Efficiency over Scale',
    category: 'Market Analysis',
    description: 'Why enterprises are shifting to highly specific SLMs on edge devices to reduce latency, ensure data privacy, and lower API costs.',
    price: 40,
    isFree: false,
  },
  {
    title: 'The AI Search Wars: Perplexity, Google, and Beyond',
    category: 'Sector Insights',
    description: 'The evolution of search engines. How AI-first approaches are changing SEO, ad revenues, and content consumption paradigms.',
    price: 45,
    isFree: false,
  },
  {
    title: 'Democratization of AI: No-Code Tools and Platforms',
    category: 'Emerging Players',
    description: 'How no-code platforms are enabling non-technical founders to build complex AI wrappers. Landscape mapping of top 50 platforms.',
    price: 0,
    isFree: true,
  },
];

async function main() {
  const client = await pool.connect();
  try {
    console.log('Clearing existing reports (if any)...');
    await client.query('DELETE FROM "ResearchReport"');

    console.log(`Seeding ${realisticReports.length} realistic reports...`);

    for (let i = 0; i < realisticReports.length; i++) {
      const r = realisticReports[i];
      const id = randomUUID();
      const releaseDate = new Date(Date.now() - i * 12 * 60 * 60 * 1000);
      const now = new Date();
      const sections = JSON.stringify([
        {
          id: 'executive-summary',
          title: 'Executive Summary',
          content: `<p>This executive summary highlights the core findings of our research into <strong>${r.title}</strong>. The market exhibits strong compound annual growth...</p>`,
        },
        {
          id: 'key-findings',
          title: 'Key Findings',
          content: '<ul><li>Rapid adoption in mid-market enterprises.</li><li>Primary barrier remains data privacy and security compliance.</li><li>Significant ROI observed within the first 6 months of deployment.</li></ul>',
        },
        {
          id: 'market-forecast',
          title: 'Market Forecast',
          content: '<p>Over the next 36 months, we anticipate a massive shift in vendor ecosystems. Organizations that fail to adopt these strategies risk obsolescence.</p>',
        },
      ]);

      await client.query(
        `INSERT INTO "ResearchReport"
          (id, title, category, description, "releaseDate", "fileUrl", price, "isFree", content, sections, "createdAt", "updatedAt")
         VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10::jsonb, $11, $12)`,
        [
          id,
          r.title,
          r.category,
          r.description,
          releaseDate,
          `/reports/report-${i + 1}.pdf`,
          r.price,
          r.isFree,
          `<p>A deep dive into <strong>${r.title}</strong>.</p>\n<p>${r.description}</p>`,
          sections,
          now,
          now,
        ]
      );

      console.log(`  ✓ [${i + 1}/${realisticReports.length}] ${r.title}`);
    }

    const countRes = await client.query('SELECT COUNT(*) FROM "ResearchReport"');
    console.log(`\n✅ Done! Total reports in DB: ${countRes.rows[0].count}`);
  } catch (e) {
    console.error('❌ Seed failed:', e);
    throw e;
  } finally {
    client.release();
    await pool.end();
  }
}

main().catch(() => process.exit(1));
