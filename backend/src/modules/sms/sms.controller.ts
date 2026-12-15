import { Controller, Get, Post, Body, UseGuards } from '@nestjs/common';
import { ApiTags, ApiBearerAuth } from '@nestjs/swagger';
import { SmsService } from './sms.service';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { CurrentUser } from '../../common/decorators/current-user.decorator';

@ApiTags('sms')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard)
@Controller('sms')
export class SmsController {
  constructor(private readonly smsService: SmsService) {}

  @Get('logs')
  getSmsLogs(@CurrentUser() user: any) {
    return this.smsService.getSmsLogs(user.shopId);
  }

  @Post('send')
  sendSms(@CurrentUser() user: any, @Body() body: { customerId: string; message: string; type: string }) {
    return this.smsService.sendSms(user.shopId, body.customerId, body.message, body.type);
  }
}
