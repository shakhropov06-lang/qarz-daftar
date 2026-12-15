import { IsString, IsNotEmpty, IsNumber, IsOptional, IsEnum, IsDateString, Min } from 'class-validator';
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Currency, InputMethod } from '@prisma/client';

export class CreateDebtDto {
  @ApiProperty({ example: 'uuid-customer-id' })
  @IsString()
  @IsNotEmpty()
  customerId: string;

  @ApiProperty({ example: 150000 })
  @IsNumber()
  @Min(1)
  amount: number;

  @ApiPropertyOptional({ example: 'Non va yog\' uchun' })
  @IsString()
  @IsOptional()
  description?: string;

  @ApiPropertyOptional({ example: '2026-12-30' })
  @IsDateString()
  @IsOptional()
  dueDate?: Date;

  @ApiPropertyOptional({ enum: Currency, default: 'UZS' })
  @IsEnum(Currency)
  @IsOptional()
  currency?: Currency;

  @ApiPropertyOptional({ enum: InputMethod, default: 'MANUAL' })
  @IsEnum(InputMethod)
  @IsOptional()
  inputMethod?: InputMethod;

  @ApiPropertyOptional({ example: 'Akmal akaga 150 ming qarz' })
  @IsString()
  @IsOptional()
  voiceText?: string;

  @ApiPropertyOptional({ example: 95.5 })
  @IsNumber()
  @IsOptional()
  voiceConfidence?: number;
}
