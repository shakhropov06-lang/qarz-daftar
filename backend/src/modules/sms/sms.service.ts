import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../database/prisma.service';

@Injectable()
export class SmsService {
  constructor(private prisma: PrismaService) {}

  async sendSms(shopId: string, customerId: string, message: string, type: string) {
    const customer = await this.prisma.customer.findUnique({ where: { id: customerId } });
    if (!customer || customer.smsDisabled) return { success: false };

    const smsLog = await this.prisma.smsLog.create({
      data: {
        shopId,
        customerId,
        phone: customer.phone,
        message,
        type: type as any,
        status: 'SENT',
        cost: 50,
        sentAt: new Date(),
      },
    });

    return { success: true, smsLog };
  }

  async getSmsLogs(shopId: string, limit = 50) {
    return this.prisma.smsLog.findMany({
      where: { shopId },
      include: { customer: { select: { name: true, phone: true } } },
      orderBy: { createdAt: 'desc' },
      take: limit,
    });
  }
}
