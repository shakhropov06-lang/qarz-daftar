import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../database/prisma.service';
import * as bcrypt from 'bcrypt';

@Injectable()
export class UsersService {
  constructor(private prisma: PrismaService) {}

  async findByPhone(phone: string) {
    return this.prisma.user.findUnique({
      where: { phone },
      include: { shop: true },
    });
  }

  async findById(id: string) {
    return this.prisma.user.findUnique({
      where: { id },
      include: { shop: true },
    });
  }

  async findByShopId(shopId: string) {
    return this.prisma.user.findMany({
      where: { shopId },
      select: {
        id: true,
        name: true,
        phone: true,
        role: true,
        isActive: true,
        lastLoginAt: true,
        createdAt: true,
      },
      orderBy: { createdAt: 'desc' },
    });
  }

  async createEmployee(shopId: string, data: { name: string; phone: string; password: string }) {
    const hashedPassword = await bcrypt.hash(data.password, 10);

    return this.prisma.user.create({
      data: {
        shopId,
        name: data.name,
        phone: data.phone,
        password: hashedPassword,
        role: 'SELLER',
      },
    });
  }

  async updateEmployee(id: string, data: Partial<{ name: string; isActive: boolean }>) {
    return this.prisma.user.update({
      where: { id },
      data,
    });
  }

  async deleteEmployee(id: string) {
    return this.prisma.user.delete({
      where: { id },
    });
  }
}
