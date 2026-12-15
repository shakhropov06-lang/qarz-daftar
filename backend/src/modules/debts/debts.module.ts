import { Module } from '@nestjs/common';
import { DebtsController } from './debts.controller';
import { DebtsService } from './debts.service';
import { CustomersModule } from '../customers/customers.module';
import { VoiceModule } from '../voice/voice.module';
import { SmsModule } from '../sms/sms.module';

@Module({
  imports: [CustomersModule, VoiceModule, SmsModule],
  controllers: [DebtsController],
  providers: [DebtsService],
  exports: [DebtsService],
})
export class DebtsModule {}
