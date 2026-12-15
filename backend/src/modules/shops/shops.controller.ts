import { Controller, Get, Patch, Body, UseGuards } from '@nestjs/common';
import { ApiTags, ApiBearerAuth, ApiOperation } from '@nestjs/swagger';
import { ShopsService } from './shops.service';
import { JwtAuthGuard } from '../../common/guards/jwt-auth.guard';
import { RolesGuard } from '../../common/guards/roles.guard';
import { Roles } from '../../common/decorators/roles.decorator';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import { UserRole } from '@prisma/client';

@ApiTags('shops')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard, RolesGuard)
@Controller('shops')
export class ShopsController {
  constructor(private readonly shopsService: ShopsService) {}

  @Get('settings')
  @ApiOperation({ summary: 'Do\'kon sozlamalarini olish' })
  getSettings(@CurrentUser() user: any) {
    return this.shopsService.getSettings(user.shopId);
  }

  @Patch('settings')
  @Roles(UserRole.OWNER)
  @ApiOperation({ summary: 'Do\'kon sozlamalarini yangilash (faqat egasi)' })
  updateSettings(@CurrentUser() user: any, @Body() settings: any) {
    return this.shopsService.updateSettings(user.shopId, settings);
  }
}
