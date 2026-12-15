import { Controller, Get, Post, Patch, Delete, Body, Param, Query, UseGuards } from '@nestjs/common';
import { ApiTags, ApiBearerAuth, ApiOperation, ApiQuery } from '@nestjs/swagger';
import { CustomersService } from './customers.service';
import { CreateCustomerDto } from './dto/create-customer.dto';
import { UpdateCustomerDto } from './dto/update-customer.dto';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { CustomerStatus } from '@prisma/client';

@ApiTags('customers')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard)
@Controller('customers')
export class CustomersController {
  constructor(private readonly customersService: CustomersService) {}

  @Post()
  @ApiOperation({ summary: 'Yangi mijoz qo\'shish' })
  create(@CurrentUser() user: any, @Body() createCustomerDto: CreateCustomerDto) {
    return this.customersService.create(user.shopId, createCustomerDto);
  }

  @Get()
  @ApiOperation({ summary: 'Mijozlar ro\'yxati' })
  @ApiQuery({ name: 'search', required: false })
  @ApiQuery({ name: 'status', required: false, enum: CustomerStatus })
  @ApiQuery({ name: 'page', required: false })
  @ApiQuery({ name: 'limit', required: false })
  findAll(
    @CurrentUser() user: any,
    @Query('search') search?: string,
    @Query('status') status?: CustomerStatus,
    @Query('page') page?: number,
    @Query('limit') limit?: number,
  ) {
    return this.customersService.findAll(user.shopId, { search, status, page, limit });
  }

  @Get('search')
  @ApiOperation({ summary: 'Fuzzy search (ovoz uchun)' })
  @ApiQuery({ name: 'q', required: true })
  fuzzySearch(@CurrentUser() user: any, @Query('q') query: string) {
    return this.customersService.fuzzySearch(user.shopId, query);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Mijoz kartochkasi' })
  findOne(@CurrentUser() user: any, @Param('id') id: string) {
    return this.customersService.findOne(id, user.shopId);
  }

  @Patch(':id')
  @ApiOperation({ summary: 'Mijozni tahrirlash' })
  update(
    @CurrentUser() user: any,
    @Param('id') id: string,
    @Body() updateCustomerDto: UpdateCustomerDto,
  ) {
    return this.customersService.update(id, user.shopId, updateCustomerDto);
  }

  @Delete(':id')
  @ApiOperation({ summary: 'Mijozni arxivlash' })
  archive(@CurrentUser() user: any, @Param('id') id: string) {
    return this.customersService.archive(id, user.shopId);
  }
}
