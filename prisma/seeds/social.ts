import fs from 'fs';
import path from 'path';
import { PrismaClient } from '../generated/prisma';

export function slugify(text: string): string {
  if (!text) return '';
  return text.toString().toLowerCase()
    .replace(/\s+/g, '-')           // Replace spaces with -
    .replace(/[^\w\-]+/g, '')       // Remove all non-word chars
    .replace(/\-\-+/g, '-')         // Replace multiple - with single -
    .replace(/^-+/, '')             // Trim - from start of text
    .replace(/-+$/, '');            // Trim - from end of text
}

export async function seedSocialStats(prisma: PrismaClient) {
  const filePath = path.join(process.cwd(), 'prisma', 'seeds', 'data', 'social.json');
  const socialData = JSON.parse(fs.readFileSync(filePath, 'utf8'));
  
  const tools = socialData.map((item: any) => {
    const domain = item.domain;
    const toolName = item.toolName;
    const dataCount = parseInt(item.dataCount, 10) || 0;
    const relatedInfluencerCount = BigInt(item.relatedInfluencerCount || 0);
    const relatedVideoCount = BigInt(item.relatedVideoCount || 0);
    const averageViews = parseFloat(item.averageViews) || 0;
    const averageEngagement = parseFloat(item.averageEngagement) || 0;
    const totalViews = BigInt(item.totalViews || 0);
    const totalEngagement = BigInt(item.totalEngagement || 0);
    const monthVisitedCount = BigInt(item.monthVisitedCount || 0);
    const whatIsSummary = item.whatIsSummary;
    
    // We match slugs strictly by what the user specified, or default to formatting the toolName
    const slug = slugify(toolName || domain);

    return {
      toolSlug: slug,
      domain,
      toolName,
      dataCount,
      relatedInfluencerCount,
      relatedVideoCount,
      averageViews,
      averageEngagement,
      totalViews,
      totalEngagement,
      monthVisitedCount,
      whatIsSummary,
    };
  });

  console.log(`Found ${tools.length} tool records to insert for social listening.`);
  
  for (const t of tools) {
    try {
      await prisma.toolSocialStat.upsert({
        where: { toolSlug: t.toolSlug },
        update: {
          domain: t.domain,
          toolName: t.toolName,
          dataCount: t.dataCount,
          relatedInfluencerCount: t.relatedInfluencerCount,
          relatedVideoCount: t.relatedVideoCount,
          averageViews: t.averageViews,
          averageEngagement: t.averageEngagement,
          totalViews: t.totalViews,
          totalEngagement: t.totalEngagement,
          monthVisitedCount: t.monthVisitedCount,
          whatIsSummary: t.whatIsSummary,
        },
        create: {
          toolSlug: t.toolSlug,
          domain: t.domain,
          toolName: t.toolName,
          dataCount: t.dataCount,
          relatedInfluencerCount: t.relatedInfluencerCount,
          relatedVideoCount: t.relatedVideoCount,
          averageViews: t.averageViews,
          averageEngagement: t.averageEngagement,
          totalViews: t.totalViews,
          totalEngagement: t.totalEngagement,
          monthVisitedCount: t.monthVisitedCount,
          whatIsSummary: t.whatIsSummary,
        }
      });
    } catch (e: any) {
      try {
        await prisma.toolSocialStat.upsert({
          where: { domain: t.domain },
          update: {
             toolSlug: t.toolSlug,
             toolName: t.toolName,
             dataCount: t.dataCount,
             relatedInfluencerCount: t.relatedInfluencerCount,
             relatedVideoCount: t.relatedVideoCount,
             averageViews: t.averageViews,
             averageEngagement: t.averageEngagement,
             totalViews: t.totalViews,
             totalEngagement: t.totalEngagement,
             monthVisitedCount: t.monthVisitedCount,
             whatIsSummary: t.whatIsSummary,
          },
          create: {
            toolSlug: t.toolSlug,
            domain: t.domain,
            toolName: t.toolName,
            dataCount: t.dataCount,
            relatedInfluencerCount: t.relatedInfluencerCount,
            relatedVideoCount: t.relatedVideoCount,
            averageViews: t.averageViews,
            averageEngagement: t.averageEngagement,
            totalViews: t.totalViews,
            totalEngagement: t.totalEngagement,
            monthVisitedCount: t.monthVisitedCount,
            whatIsSummary: t.whatIsSummary,
          }
        });
      } catch (err2: any) {}
    }
  }

  const count = await prisma.toolSocialStat.count();
  console.log(`Finished Social Stats seeding. Total records in tool_social_stats: ${count}`);
}
