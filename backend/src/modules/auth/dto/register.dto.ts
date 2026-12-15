import { IsString, IsNotEmpty, MinLength, Matches } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class RegisterDto {
  @ApiProperty({
    example: 'Akmal Karimov',
    description: 'Foydalanuvchi ismi',
  })
  @IsString()
  @IsNotEmpty()
  name: string;

  @ApiProperty({
    example: '+998901234567',
    description: 'Telefon raqami (+998 formatida)',
  })
  @IsString()
  @IsNotEmpty()
  @Matches(/^\+998[0-9]{9}$/, {
    message: 'Telefon raqami +998 bilan boshlanishi va 12 ta belgidan iborat bo\'lishi kerak',
  })
  phone: string;

  @ApiProperty({
    example: 'password123',
    description: 'Parol (kamida 6 ta belgi)',
  })
  @IsString()
  @IsNotEmpty()
  @MinLength(6)
  password: string;

  @ApiProperty({
    example: 'Mening do\'konim',
    description: 'Do\'kon nomi',
  })
  @IsString()
  @IsNotEmpty()
  shopName: string;
}
