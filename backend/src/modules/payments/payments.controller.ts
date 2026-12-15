import { Controller, Get, Post, Body, Param, Query, UseGuards } from '@nestjs/common';
import { ApiTags, ApiBearerAuth } from '@nestjs/swagger';
import { PaymentsService } from './payments.service';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { CurrentUser } from '../../common/decorators/current-user.decorator';

@ApiTags('payments')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard)
@Controller('payments')
export class PaymentsController {
  constructor(private readonly paymentsService: PaymentsService) {}

  @Post()
  create(@CurrentUser() user: any, @Body() body: any) {
    return this.paymentsService.create(user.shopId, user.id, body);
  }

  @Post(':id/confirm')
  confirm(@CurrentUser() user: any, @Param('id') id: string) {
    return this.paymentsService.confirmPayment(id, user.shopId);
  }

  @Get()
  findAll(
    @CurrentUser() user: any,
    @Query('customerId') customerId?: string,
    @Query('page') page?: number,
    @Query('limit') limit?: number,
  ) {
    return this.paymentsService.findAll(user.shopId, { customerId, page, limit });
  }
}
