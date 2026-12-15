import { Injectable, NotFoundException, ConflictException } from '@nestjs/common';
import { PrismaService } from '../../database/prisma.service';
import { CreateCustomerDto } from './dto/create-customer.dto';
import { UpdateCustomerDto } from './dto/update-customer.dto';
import { CustomerStatus } from '@prisma/client';

@Injectable()
export class CustomersService {
  constructor(private prisma: PrismaService) {}

  async create(shopId: string, createCustomerDto: CreateCustomerDto) {
    const existing = await this.prisma.customer.findFirst({
      where: { shopId, phone: createCustomerDto.phone },
    });

    if (existing) {
      throw new ConflictException('Bu telefon raqami bilan mijoz allaqachon mavjud');
    }

    return this.prisma.customer.create({
      data: { shopId, ...createCustomerDto },
    });
  }

  async findAll(shopId: string, params?: {
    search?: string;
    status?: CustomerStatus;
    page?: number;
    limit?: number;
  }) {
    const { search, status, page = 1, limit = 50 } = params || {};
    const skip = (page - 1) * limit;

    const where: any = { shopId };
    if (status) where.status = status;
    if (search) {
      where.OR = [
        { name: { contains: search, mode: 'insensitive' } },
        { nickname: { contains: search, mode: 'insensitive' } },
        { phone: { contains: search } },
      ];
    }

    const [customers, total] = await Promise.all([
      this.prisma.customer.findMany({
        where,
        skip,
        take: limit,
        orderBy: { balance: 'desc' },
      }),
      this.prisma.customer.count({ where }),
    ]);

    return {
      data: customers,
      meta: {
        total,
        page,
        limit,
        totalPages: Math.ceil(total / limit),
      },
    };
  }

  async findOne(id: string, shopId: string) {
    const customer = await this.prisma.customer.findFirst({
      where: { id, shopId },
      include: {
        debts: {
          where: { status: { in: ['CONFIRMED', 'PARTIAL'] } },
          orderBy: { createdAt: 'desc' },
          take: 10,
        },
        payments: {
          orderBy: { createdAt: 'desc' },
          take: 10,
        },
      },
    });

    if (!customer) throw new NotFoundException('Mijoz topilmadi');
    return customer;
  }

  async update(id: string, shopId: string, updateCustomerDto: UpdateCustomerDto) {
    const customer = await this.findOne(id, shopId);
    return this.prisma.customer.update({
      where: { id: customer.id },
      data: updateCustomerDto,
    });
  }

  async archive(id: string, shopId: string) {
    const customer = await this.findOne(id, shopId);
    if (customer.balance > 0) {
      throw new ConflictException('Qarzi bor mijozni arxivlab bo\'lmaydi');
    }
    return this.prisma.customer.update({
      where: { id: customer.id },
      data: { status: CustomerStatus.ARCHIVED },
    });
  }

  // Fuzzy search - ovozdan ism topish
  async fuzzySearch(shopId: string, query: string, limit = 10) {
    const customers = await this.prisma.customer.findMany({
      where: {
        shopId,
        status: CustomerStatus.ACTIVE,
        OR: [
          { name: { contains: query, mode: 'insensitive' } },
          { nickname: { contains: query, mode: 'insensitive' } },
        ],
      },
      take: limit,
      orderBy: [{ lastDebtDate: 'desc' }],
    });

    return customers.map(customer => ({
      ...customer,
      matchScore: this.calculateSimilarity(
        query.toLowerCase(),
        customer.name.toLowerCase(),
        customer.nickname?.toLowerCase(),
      ),
    })).sort((a, b) => b.matchScore - a.matchScore);
  }

  private calculateSimilarity(query: string, name: string, nickname?: string): number {
    let maxScore = 0;
    if (name.includes(query)) maxScore = Math.max(maxScore, 90);
    else if (name.startsWith(query)) maxScore = Math.max(maxScore, 80);
    if (nickname) {
      if (nickname.includes(query)) maxScore = Math.max(maxScore, 85);
      else if (nickname.startsWith(query)) maxScore = Math.max(maxScore, 75);
    }
    return maxScore;
  }
}
