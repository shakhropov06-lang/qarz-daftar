import { Controller, Get, Post, Patch, Delete, Body, Param, UseGuards } from '@nestjs/common';
import { ApiTags, ApiBearerAuth, ApiOperation } from '@nestjs/swagger';
import { UsersService } from './users.service';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { RolesGuard } from '../../common/guards/roles.guard';
import { Roles } from '../../common/decorators/roles.decorator';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { UserRole } from '@prisma/client';

@ApiTags('users')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard, RolesGuard)
@Controller('users')
export class UsersController {
  constructor(private readonly usersService: UsersService) {}

  @Get('employees')
  @Roles(UserRole.OWNER)
  @ApiOperation({ summary: 'Xodimlar ro\'yxati (faqat egasi)' })
  async getEmployees(@CurrentUser() user: any) {
    return this.usersService.findByShopId(user.shopId);
  }

  @Post('employees')
  @Roles(UserRole.OWNER)
  @ApiOperation({ summary: 'Yangi xodim qo\'shish (faqat egasi)' })
  async createEmployee(
    @CurrentUser() user: any,
    @Body() data: { name: string; phone: string; password: string },
  ) {
    return this.usersService.createEmployee(user.shopId, data);
  }

  @Patch('employees/:id')
  @Roles(UserRole.OWNER)
  @ApiOperation({ summary: 'Xodimni tahrirlash (faqat egasi)' })
  async updateEmployee(
    @Param('id') id: string,
    @Body() data: Partial<{ name: string; isActive: boolean }>,
  ) {
    return this.usersService.updateEmployee(id, data);
  }

  @Delete('employees/:id')
  @Roles(UserRole.OWNER)
  @ApiOperation({ summary: 'Xodimni o\'chirish (faqat egasi)' })
  async deleteEmployee(@Param('id') id: string) {
    return this.usersService.deleteEmployee(id);
  }
}
