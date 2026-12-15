import { Injectable, NotFoundException, BadRequestException } from '@nestjs/common';
import { PrismaService } from '../../database/prisma.service';
import { CreateDebtDto } from './dto/create-debt.dto';
import { DebtStatus, InputMethod } from '@prisma/client';

@Injectable()
export class DebtsService {
  constructor(private prisma: PrismaService) {}

  // Qarz yaratish
  async create(shopId: string, userId: string, createDebtDto: CreateDebtDto) {
    const customer = await this.prisma.customer.findFirst({
      where: { id: createDebtDto.customerId, shopId },
    });

    if (!customer) {
      throw new NotFoundException('Mijoz topilmadi');
    }

    // Qarz limiti tekshirish
    if (customer.limit && customer.limit > 0) {
      const newBalance = customer.balance + createDebtDto.amount;
      if (newBalance > customer.limit) {
        throw new BadRequestException(
          `Qarz limiti oshib ketadi! Limit: ${customer.limit}, Joriy qarz: ${customer.balance}`
        );
      }
    }

    return this.prisma.debt.create({
      data: {
        shopId,
        customerId: createDebtDto.customerId,
        amount: createDebtDto.amount,
        remainingAmount: createDebtDto.amount,
        currency: createDebtDto.currency || 'UZS',
        description: createDebtDto.description,
        dueDate: createDebtDto.dueDate,
        status: DebtStatus.PENDING,
        inputMethod: createDebtDto.inputMethod || InputMethod.MANUAL,
        voiceText: createDebtDto.voiceText,
        voiceConfidence: createDebtDto.voiceConfidence,
        createdById: userId,
      },
      include: {
        customer: true,
        createdBy: { select: { id: true, name: true, role: true } },
      },
    });
  }

  // Kun oxirida tasdiqlash
  async getPending(shopId: string, date?: Date) {
    const startOfDay = date ? new Date(date) : new Date();
    startOfDay.setHours(0, 0, 0, 0);
    const endOfDay = new Date(startOfDay);
    endOfDay.setHours(23, 59, 59, 999);

    return this.prisma.debt.findMany({
      where: {
        shopId,
        status: DebtStatus.PENDING,
        createdAt: {
          gte: startOfDay,
          lte: endOfDay,
        },
      },
      include: {
        customer: true,
        createdBy: { select: { id: true, name: true } },
      },
      orderBy: { createdAt: 'asc' },
    });
  }

  // Qarzlarni tasdiqlash
  async confirmDebts(shopId: string, userId: string, debtIds: string[]) {
    const debts = await this.prisma.debt.findMany({
      where: {
        id: { in: debtIds },
        shopId,
        status: DebtStatus.PENDING,
      },
      include: { customer: true },
    });

    if (debts.length === 0) {
      throw new NotFoundException('Tasdiqlanishi kerak bo\'lgan qarzlar topilmadi');
    }

    // Transaction ichida tasdiqlash va mijoz balansini yangilash
    const confirmed = await this.prisma.$transaction(async (tx) => {
      const confirmedDebts = [];

      for (const debt of debts) {
        // Qarzni tasdiqlash
        const updated = await tx.debt.update({
          where: { id: debt.id },
          data: {
            status: DebtStatus.CONFIRMED,
            confirmedById: userId,
            confirmedAt: new Date(),
          },
          include: { customer: true },
        });

        // Mijoz balansini yangilash
        await tx.customer.update({
          where: { id: debt.customerId },
          data: {
            totalDebt: { increment: debt.amount },
            balance: { increment: debt.amount },
            lastDebtDate: new Date(),
          },
        });

        confirmedDebts.push(updated);
      }

      return confirmedDebts;
    });

    return confirmed;
  }

  // Qarzni tahrirlash (faqat PENDING holatda)
  async update(id: string, shopId: string, userId: string, data: Partial<CreateDebtDto>) {
    const debt = await this.prisma.debt.findFirst({
      where: { id, shopId },
    });

    if (!debt) {
      throw new NotFoundException('Qarz topilmadi');
    }

    if (debt.status !== DebtStatus.PENDING) {
      throw new BadRequestException('Faqat tasdiqlanmagan qarzlarni tahrirlash mumkin');
    }

    return this.prisma.debt.update({
      where: { id },
      data: {
        amount: data.amount,
        remainingAmount: data.amount,
        description: data.description,
        dueDate: data.dueDate,
      },
      include: { customer: true },
    });
  }

  // Qarzni o'chirish
  async delete(id: string, shopId: string) {
    const debt = await this.prisma.debt.findFirst({
      where: { id, shopId },
    });

    if (!debt) {
      throw new NotFoundException('Qarz topilmadi');
    }

    if (debt.status !== DebtStatus.PENDING) {
      throw new BadRequestException('Faqat tasdiqlanmagan qarzlarni o\'chirish mumkin');
    }

    return this.prisma.debt.delete({ where: { id } });
  }

  // Barcha qarzlar ro'yxati
  async findAll(shopId: string, params?: {
    customerId?: string;
    status?: DebtStatus;
    page?: number;
    limit?: number;
  }) {
    const { customerId, status, page = 1, limit = 50 } = params || {};
    const skip = (page - 1) * limit;

    const where: any = { shopId };
    if (customerId) where.customerId = customerId;
    if (status) where.status = status;

    const [debts, total] = await Promise.all([
      this.prisma.debt.findMany({
        where,
        skip,
        take: limit,
        include: {
          customer: { select: { id: true, name: true, phone: true } },
          createdBy: { select: { id: true, name: true } },
        },
        orderBy: { createdAt: 'desc' },
      }),
      this.prisma.debt.count({ where }),
    ]);

    return {
      data: debts,
      meta: {
        total,
        page,
        limit,
        totalPages: Math.ceil(total / limit),
      },
    };
  }

  // Muddati o'tgan qarzlar
  async getOverdue(shopId: string) {
    return this.prisma.debt.findMany({
      where: {
        shopId,
        status: { in: [DebtStatus.CONFIRMED, DebtStatus.PARTIAL] },
        dueDate: { lt: new Date() },
      },
      include: {
        customer: true,
      },
      orderBy: { dueDate: 'asc' },
    });
  }

  // Statistika
  async getStats(shopId: string) {
    const [totalDebts, pendingDebts, overdueDebts, totalAmount] = await Promise.all([
      this.prisma.debt.count({
        where: { shopId, status: { in: [DebtStatus.CONFIRMED, DebtStatus.PARTIAL] } },
      }),
      this.prisma.debt.count({
        where: { shopId, status: DebtStatus.PENDING },
      }),
      this.prisma.debt.count({
        where: {
          shopId,
          status: { in: [DebtStatus.CONFIRMED, DebtStatus.PARTIAL] },
          dueDate: { lt: new Date() },
        },
      }),
      this.prisma.debt.aggregate({
        where: { shopId, status: { in: [DebtStatus.CONFIRMED, DebtStatus.PARTIAL] } },
        _sum: { remainingAmount: true },
      }),
    ]);

    return {
      totalDebts,
      pendingDebts,
      overdueDebts,
      totalAmount: totalAmount._sum.remainingAmount || 0,
    };
  }
}
