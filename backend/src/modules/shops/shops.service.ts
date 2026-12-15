import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../database/prisma.service';

@Injectable()
export class ShopsService {
  constructor(private prisma: PrismaService) {}

  async findOne(id: string) {
    return this.prisma.shop.findUnique({ where: { id } });
  }

  async update(id: string, data: any) {
    return this.prisma.shop.update({
      where: { id },
      data,
    });
  }

  async getSettings(shopId: string) {
    return this.prisma.shop.findUnique({
      where: { id: shopId },
      select: {
        id: true,
        name: true,
        phone: true,
        address: true,
        currency: true,
        smsProvider: true,
        smsAutoReminder: true,
        smsReminderDays: true,
        smsBeforeDueDays: true,
        autoConfirmEnabled: true,
        autoConfirmTime: true,
        requirePin: true,
        requireBiometric: true,
      },
    });
  }

  async updateSettings(shopId: string, settings: any) {
    return this.prisma.shop.update({
      where: { id: shopId },
      data: settings,
    });
  }
}
