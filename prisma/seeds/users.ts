import { PrismaClient, Role } from '../generated/prisma';

import bcrypt from 'bcrypt';

export async function seedUsers(prisma: PrismaClient) {
    const hashedPassword = await bcrypt.hash('password@123!', 10);

    const users = [
        {
            email: 'admin@example.com',
            name: 'Admin User',
            password: hashedPassword,
            role: Role.ADMIN,
            emailVerified: true,
        },
        {
            email: 'user@example.com',
            name: 'Regular User',
            password: hashedPassword,
            role: Role.USER,
            emailVerified: true,
        },
    ];

    for (const user of users) {
        await prisma.user.upsert({
            where: { email: user.email },
            update: { password: hashedPassword, emailVerified: true },
            create: user,
        });
    }

    console.log('Users seeded.');
}
