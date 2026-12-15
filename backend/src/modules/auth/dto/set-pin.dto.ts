import { IsString, Matches, Length } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class SetPinDto {
  @ApiProperty({
    example: '1234',
    description: 'PIN kod (4-6 ta raqam)',
  })
  @IsString()
  @Length(4, 6)
  @Matches(/^[0-9]+$/, {
    message: 'PIN faqat raqamlardan iborat bo\'lishi kerak',
  })
  pin: string;
}
