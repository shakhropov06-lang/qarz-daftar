import { IsString, IsNotEmpty, IsOptional, IsNumber, Matches } from 'class-validator';
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';

export class CreateCustomerDto {
  @ApiProperty({ example: 'Akmal Karimov' })
  @IsString()
  @IsNotEmpty()
  name: string;

  @ApiPropertyOptional({ example: 'Akmal aka' })
  @IsString()
  @IsOptional()
  nickname?: string;

  @ApiProperty({ example: '+998901234567' })
  @IsString()
  @IsNotEmpty()
  @Matches(/^\+998[0-9]{9}$/)
  phone: string;

  @ApiPropertyOptional({ example: 'Toshkent shahar' })
  @IsString()
  @IsOptional()
  address?: string;

  @ApiPropertyOptional({ example: 'Doimiy mijoz' })
  @IsString()
  @IsOptional()
  notes?: string;

  @ApiPropertyOptional({ example: 1000000 })
  @IsNumber()
  @IsOptional()
  limit?: number;
}
