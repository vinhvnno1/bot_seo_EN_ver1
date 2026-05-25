import { PrismaClient } from '../generated/prisma';

export async function seedSponsorCampaign(prisma: PrismaClient) {
  const ADMIN_EMAIL = 'admin@example.com';

  const admin = await prisma.user.findFirst({
    where: { email: ADMIN_EMAIL },
  });

  if (!admin) {
    console.log('  ⚠️  Admin user not found — skipping sponsor campaign seed.');
    return;
  }


  const campaigns = [
    { 
        type: 'TOP_PLACEMENT', 
        toolSlug: 'LadyTech', 
        landingUrl: 'https://ladytech.net', 
        rejectionReason: 'SEO-optimized blog writing tool. 🔔',
        priorityBid: 0.25,
        budget: 500,
        pacingType: 'EVEN',
        adPlan: { name: 'Standard Placements', basePrice: 5.0, cpcPrice: 0.1, cpmPrice: 2.0, cpvPrice: 0.05, placements: ['HOME', 'CATEGORY'] }
    }, 
    { 
        type: 'FEATURED', 
        toolSlug: 'chatgpt', 
        landingUrl: 'https://chat.openai.com', 
        rejectionReason: 'AI Chatbot Banner',
        priorityBid: 0.15,
        budget: 1000,
        pacingType: 'AHEAD',
        adPlan: { name: 'Standard Placements', basePrice: 5.0, cpcPrice: 0.1, cpmPrice: 2.0, cpvPrice: 0.05, placements: ['HOME'] }
    },
    { 
        type: 'SPONSORED', 
        toolSlug: 'jasper-ai', 
        landingUrl: 'https://www.jasper.ai', 
        rejectionReason: 'Content Sponsor',
        priorityBid: 0.08,
        budget: 300,
        pacingType: 'ASAP',
        adPlan: { name: 'Premium Placements', basePrice: 15.0, cpcPrice: 0.5, cpmPrice: 5.0, cpvPrice: 0.15, placements: ['HOME', 'SEARCH'] }
    },
    { 
        type: 'BANNER', 
        toolSlug: 'synthesia', 
        landingUrl: 'https://www.synthesia.io', 
        rejectionReason: 'Video AI Ad',
        priorityBid: 5.0,
        budget: 2000,
        pacingType: 'EVEN',
        adPlan: { name: 'Premium Placements', basePrice: 15.0, cpcPrice: 0.5, cpmPrice: 5.0, cpvPrice: 0.15, placements: ['TOOL_DETAIL'] }
    },
    // Adding a Custom Plan Campaign
    { 
        type: 'CUSTOM', 
        toolSlug: 'midjourney', 
        landingUrl: 'https://www.midjourney.com', 
        rejectionReason: 'High Priority Custom Bid',
        priorityBid: 2.0,
        budget: 5000,
        pacingType: 'AHEAD',
        adPlan: { name: 'Custom Growth', basePrice: 50.0, cpcPrice: 1.0, cpmPrice: 10.0, cpvPrice: 0.5, placements: ['HOME', 'SEARCH', 'CATEGORY'] }
    },
  ];

  for (const camp of campaigns) {
      const existing = await prisma.campaign.findFirst({
        where: {
          toolSlug: camp.toolSlug,
          // We don't match by type anymore since we might want multiple types for one tool in theory
        },
      });

      const data = {
        status: 'ACTIVE' as any,
        landingUrl: camp.landingUrl,
        rejectionReason: camp.rejectionReason,
        startDate: new Date(),
        endDate: new Date(Date.now() + 30 * 24 * 60 * 60 * 1000), // 30 days from now
        priorityBid: camp.priorityBid,
        budget: camp.budget,
        pacingType: camp.pacingType,
        adPlan: camp.adPlan,
        dailyWeight: Math.floor(Math.random() * 1000) + 100, // Initial weight for testing
      };

      if (existing) {
        await prisma.campaign.update({
          where: { id: existing.id },
          data,
        });
        console.log(`  ✅ Sponsor campaign updated: ${camp.toolSlug}`);
      } else {
        await prisma.campaign.create({
          data: {
            userId: admin.id,
            type: camp.type,
            toolSlug: camp.toolSlug,
            clicks: Math.floor(Math.random() * 100),
            impressions: Math.floor(Math.random() * 5000),
            locale: 'en',
            ...data,
          },
        });
        console.log(`  ✅ Sponsor campaign created: ${camp.toolSlug}`);
      }
  }
}
