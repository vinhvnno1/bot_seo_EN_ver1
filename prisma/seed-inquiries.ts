import 'dotenv/config';
import { Pool } from 'pg';
import { randomUUID } from 'crypto';

const pool = new Pool({ connectionString: process.env.DATABASE_URL as string });

async function main() {
  const client = await pool.connect();
  try {
    console.log('🌱 Seeding missing dummy inquiries...');

    // Get an admin user
    const userRes = await client.query('SELECT id, email FROM "User" WHERE role = $1 ORDER BY "createdAt" ASC LIMIT 1', ['ADMIN']);
    if (userRes.rowCount === 0) {
      console.log('No ADMIN user found. Aborting.');
      return;
    }
    const adminUser = userRes.rows[0];
    console.log(`Using admin user: ${adminUser.email} (${adminUser.id})`);

    const now = new Date();

    const inquiriesConfig = [
      { type: 'GPT', toolName: 'Test Submission GPT', toolUrl: 'https://chat.openai.com/g/g-testgpt' },
      { type: 'BUSINESS', toolName: 'Enterprise AI Request', toolUrl: 'https://example.com/business' },
      { type: 'GUEST_POST', toolName: 'Future of AGI Post', toolUrl: 'https://example.com/blog' },
      { type: 'SUBMIT', toolName: 'Basic Tool Submission', toolUrl: 'https://example.com/tool' },
      { type: 'GPT', toolName: 'Coding Assistant Model', toolUrl: 'https://chat.openai.com/g/g-code', status: 'APPROVED' },
    ];

    for (let i = 0; i < inquiriesConfig.length; i++) {
        const conf = inquiriesConfig[i];
        const id = randomUUID();
        
        await client.query(
            `INSERT INTO "Submission"
              (id, "userId", "toolName", "toolUrl", "toolCategory", type, status, "toolDescription", "createdAt", "updatedAt")
             VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10)`,
            [
              id,
              adminUser.id,
              conf.toolName,
              conf.toolUrl,
              'General',
              conf.type,
              conf.status || 'PENDING',
              `This is an example inquiry of type ${conf.type}.`,
              now,
              now,
            ]
        );
        console.log(`  ✓ Created ${conf.type} inquiry: ${conf.toolName}`);
    }

    const countRes = await client.query('SELECT COUNT(*) FROM "Submission" WHERE "userId" = $1 AND type IN ($2, $3, $4)', [adminUser.id, 'BUSINESS', 'GPT', 'GUEST_POST']);
    console.log(`\n✅ Done! Total relevant inquiries for user: ${countRes.rows[0].count}`);
  } catch (e) {
    console.error('❌ Seed failed:', e);
    throw e;
  } finally {
    client.release();
    await pool.end();
  }
}

main().catch(() => process.exit(1));
