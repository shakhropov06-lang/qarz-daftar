import { Controller, Get, Post, Patch, Delete, Body, Param, Query, UseGuards } from '@nestjs/common';
import { ApiTags, ApiBearerAuth, ApiOperation, ApiQuery } from '@nestjs/swagger';
import { DebtsService } from './debts.service';
import { CreateDebtDto } from './dto/create-debt.dto';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { DebtStatus } from '@prisma/client';

@ApiTags('debts')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard)
@Controller('debts')
export class DebtsController {
  constructor(private readonly debtsService: DebtsService) {}

  @Post()
  @ApiOperation({ summary: 'Yangi qarz kiritish' })
  create(@CurrentUser() user: any, @Body() createDebtDto: CreateDebtDto) {
    return this.debtsService.create(user.shopId, user.id, createDebtDto);
  }

  @Get('pending')
  @ApiOperation({ summary: 'Tasdiqlanmagan qarzlar (kun oxirida tasdiqlash)' })
  getPending(@CurrentUser() user: any, @Query('date') date?: string) {
    return this.debtsService.getPending(user.shopId, date ? new Date(date) : undefined);
  }

  @Post('confirm')
  @ApiOperation({ summary: 'Qarzlarni tasdiqlash' })
  confirmDebts(@CurrentUser() user: any, @Body() body: { debtIds: string[] }) {
    return this.debtsService.confirmDebts(user.shopId, user.id, body.debtIds);
  }

  @Get('overdue')
  @ApiOperation({ summary: 'Muddati o\'tgan qarzlar' })
  getOverdue(@CurrentUser() user: any) {
    return this.debtsService.getOverdue(user.shopId);
  }

  @Get('stats')
  @ApiOperation({ summary: 'Qarzlar statistikasi' })
  getStats(@CurrentUser() user: any) {
    return this.debtsService.getStats(user.shopId);
  }

  @Get()
  @ApiOperation({ summary: 'Barcha qarzlar' })
  @ApiQuery({ name: 'customerId', required: false })
  @ApiQuery({ name: 'status', required: false, enum: DebtStatus })
  findAll(
    @CurrentUser() user: any,
    @Query('customerId') customerId?: string,
    @Query('status') status?: DebtStatus,
    @Query('page') page?: number,
    @Query('limit') limit?: number,
  ) {
    return this.debtsService.findAll(user.shopId, { customerId, status, page, limit });
  }

  @Patch(':id')
  @ApiOperation({ summary: 'Qarzni tahrirlash (faqat PENDING)' })
  update(
    @CurrentUser() user: any,
    @Param('id') id: string,
    @Body() data: Partial<CreateDebtDto>,
  ) {
    return this.debtsService.update(id, user.shopId, user.id, data);
  }

  @Delete(':id')
  @ApiOperation({ summary: 'Qarzni o\'chirish (faqat PENDING)' })
  delete(@CurrentUser() user: any, @Param('id') id: string) {
    return this.debtsService.delete(id, user.shopId);
  }
}
