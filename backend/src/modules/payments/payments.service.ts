import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../database/prisma.service';
import { PaymentType, PaymentStatus, DebtStatus } from '@prisma/client';

@Injectable()
export class PaymentsService {
  constructor(private prisma: PrismaService) {}

  async create(shopId: string, userId: string, data: {
    customerId: string;
    amount: number;
    type: PaymentType;
    description?: string;
  }) {
    return this.prisma.$transaction(async (tx) => {
      const payment = await tx.payment.create({
        data: {
          shopId,
          customerId: data.customerId,
          amount: data.amount,
          type: data.type,
          description: data.description,
          status: PaymentStatus.PENDING,
          createdById: userId,
        },
      });

      return payment;
    });
  }

  async confirmPayment(paymentId: string, shopId: string) {
    return this.prisma.$transaction(async (tx) => {
      const payment = await tx.payment.findFirst({
        where: { id: paymentId, shopId },
        include: { customer: true },
      });

      if (!payment) throw new Error('To\'lov topilmadi');

      const debts = await tx.debt.findMany({
        where: {
          customerId: payment.customerId,
          status: { in: [DebtStatus.CONFIRMED, DebtStatus.PARTIAL] },
        },
        orderBy: { createdAt: 'asc' },
      });

      let remainingPayment = payment.amount;

      for (const debt of debts) {
        if (remainingPayment <= 0) break;

        const amountToPay = Math.min(remainingPayment, debt.remainingAmount);

        await tx.paymentDistribution.create({
          data: {
            paymentId: payment.id,
            debtId: debt.id,
            amount: amountToPay,
          },
        });

        const newRemainingAmount = debt.remainingAmount - amountToPay;

        await tx.debt.update({
          where: { id: debt.id },
          data: {
            remainingAmount: newRemainingAmount,
            status: newRemainingAmount === 0 ? DebtStatus.PAID : DebtStatus.PARTIAL,
          },
        });

        remainingPayment -= amountToPay;
      }

      await tx.payment.update({
        where: { id: payment.id },
        data: {
          status: PaymentStatus.CONFIRMED,
          confirmedAt: new Date(),
        },
      });

      await tx.customer.update({
        where: { id: payment.customerId },
        data: {
          totalPaid: { increment: payment.amount },
          balance: { decrement: payment.amount },
          lastPaymentDate: new Date(),
        },
      });

      return payment;
    });
  }

  async findAll(shopId: string, params?: { customerId?: string; page?: number; limit?: number }) {
    const { customerId, page = 1, limit = 50 } = params || {};
    const skip = (page - 1) * limit;

    const where: any = { shopId };
    if (customerId) where.customerId = customerId;

    const [payments, total] = await Promise.all([
      this.prisma.payment.findMany({
        where,
        skip,
        take: limit,
        include: {
          customer: { select: { name: true, phone: true } },
          createdBy: { select: { name: true } },
        },
        orderBy: { createdAt: 'desc' },
      }),
      this.prisma.payment.count({ where }),
    ]);

    return { data: payments, meta: { total, page, limit, totalPages: Math.ceil(total / limit) } };
  }
}
