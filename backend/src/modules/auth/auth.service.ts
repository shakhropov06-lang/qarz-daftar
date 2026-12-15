import { Injectable, UnauthorizedException, ConflictException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import * as bcrypt from 'bcrypt';
import { PrismaService } from '../../database/prisma.service';
import { RegisterDto } from './dto/register.dto';
import { LoginDto } from './dto/login.dto';

@Injectable()
export class AuthService {
  constructor(
    private prisma: PrismaService,
    private jwtService: JwtService,
  ) {}

  async register(registerDto: RegisterDto) {
    // Telefon raqami mavjudligini tekshirish
    const existingUser = await this.prisma.user.findUnique({
      where: { phone: registerDto.phone },
    });

    if (existingUser) {
      throw new ConflictException('Bu telefon raqami allaqachon ro\'yxatdan o\'tgan');
    }

    // Parolni xeshlash
    const hashedPassword = await bcrypt.hash(registerDto.password, 10);

    // Do'kon yaratish (agar yangi foydalanuvchi bo'lsa)
    const shop = await this.prisma.shop.create({
      data: {
        name: registerDto.shopName,
        phone: registerDto.phone,
      },
    });

    // Foydalanuvchi yaratish (OWNER rolida)
    const user = await this.prisma.user.create({
      data: {
        name: registerDto.name,
        phone: registerDto.phone,
        password: hashedPassword,
        role: 'OWNER',
        shopId: shop.id,
      },
      include: {
        shop: true,
      },
    });

    // JWT token yaratish
    const token = this.generateToken(user);

    return {
      user: {
        id: user.id,
        name: user.name,
        phone: user.phone,
        role: user.role,
        shop: user.shop,
      },
      token,
    };
  }

  async login(loginDto: LoginDto) {
    // Foydalanuvchini topish
    const user = await this.prisma.user.findUnique({
      where: { phone: loginDto.phone },
      include: {
        shop: true,
      },
    });

    if (!user) {
      throw new UnauthorizedException('Telefon raqami yoki parol noto\'g\'ri');
    }

    // Parolni tekshirish
    const isPasswordValid = await bcrypt.compare(loginDto.password, user.password);

    if (!isPasswordValid) {
      throw new UnauthorizedException('Telefon raqami yoki parol noto\'g\'ri');
    }

    // Faol emasligini tekshirish
    if (!user.isActive) {
      throw new UnauthorizedException('Hisobingiz faol emas');
    }

    // Oxirgi kirish vaqtini yangilash
    await this.prisma.user.update({
      where: { id: user.id },
      data: { lastLoginAt: new Date() },
    });

    // JWT token yaratish
    const token = this.generateToken(user);

    return {
      user: {
        id: user.id,
        name: user.name,
        phone: user.phone,
        role: user.role,
        shop: user.shop,
      },
      token,
    };
  }

  async validateUser(phone: string, password: string) {
    const user = await this.prisma.user.findUnique({
      where: { phone },
      include: { shop: true },
    });

    if (!user) {
      return null;
    }

    const isPasswordValid = await bcrypt.compare(password, user.password);

    if (!isPasswordValid) {
      return null;
    }

    return user;
  }

  async validatePin(userId: string, pin: string) {
    const user = await this.prisma.user.findUnique({
      where: { id: userId },
    });

    if (!user || !user.pin) {
      return false;
    }

    return bcrypt.compare(pin, user.pin);
  }

  async setPin(userId: string, pin: string) {
    const hashedPin = await bcrypt.hash(pin, 10);

    await this.prisma.user.update({
      where: { id: userId },
      data: { pin: hashedPin },
    });

    return { message: 'PIN muvaffaqiyatli o\'rnatildi' };
  }

  private generateToken(user: any) {
    const payload = {
      sub: user.id,
      phone: user.phone,
      role: user.role,
      shopId: user.shopId,
    };

    return this.jwtService.sign(payload);
  }

  async getProfile(userId: string) {
    const user = await this.prisma.user.findUnique({
      where: { id: userId },
      include: {
        shop: true,
      },
      select: {
        id: true,
        name: true,
        phone: true,
        role: true,
        isActive: true,
        lastLoginAt: true,
        createdAt: true,
        shop: {
          select: {
            id: true,
            name: true,
            phone: true,
            address: true,
            currency: true,
          },
        },
      },
    });

    return user;
  }
}
