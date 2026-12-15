import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../database/prisma.service';

@Injectable()
export class ReportsService {
  constructor(private prisma: PrismaService) {}

  async getDashboard(shopId: string) {
    const [totalCustomers, totalDebts, totalPaid, pendingDebts, overdueDebts] = await Promise.all([
      this.prisma.customer.count({ where: { shopId, status: 'ACTIVE' } }),
      this.prisma.customer.aggregate({
        where: { shopId },
        _sum: { totalDebt: true },
      }),
      this.prisma.customer.aggregate({
        where: { shopId },
        _sum: { totalPaid: true },
      }),
      this.prisma.debt.count({ where: { shopId, status: 'PENDING' } }),
      this.prisma.debt.count({
        where: {
          shopId,
          status: { in: ['CONFIRMED', 'PARTIAL'] },
          dueDate: { lt: new Date() },
        },
      }),
    ]);

    return {
      totalCustomers,
      totalDebts: totalDebts._sum.totalDebt || 0,
      totalPaid: totalPaid._sum.totalPaid || 0,
      balance: (totalDebts._sum.totalDebt || 0) - (totalPaid._sum.totalPaid || 0),
      pendingDebts,
      overdueDebts,
    };
  }

  async getTopDebtors(shopId: string, limit = 10) {
    return this.prisma.customer.findMany({
      where: { shopId, balance: { gt: 0 } },
      orderBy: { balance: 'desc' },
      take: limit,
      select: {
        id: true,
        name: true,
        phone: true,
        balance: true,
        lastDebtDate: true,
      },
    });
  }
}
