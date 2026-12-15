import { Injectable } from '@nestjs/common';
import { CustomersService } from '../customers/customers.service';

@Injectable()
export class VoiceService {
  constructor(private customersService: CustomersService) {}

  async parseVoiceText(shopId: string, text: string) {
    const result = {
      originalText: text,
      customer: null,
      amount: null,
      description: null,
      dueDate: null,
      currency: 'UZS',
      confidence: 0,
      candidates: [],
    };

    const customerInfo = await this.extractCustomerName(shopId, text);
    result.customer = customerInfo.customer;
    result.candidates = customerInfo.candidates;
    result.confidence = customerInfo.confidence;

    result.amount = this.extractAmount(text);
    result.description = this.extractDescription(text);
    result.dueDate = this.extractDueDate(text);
    result.currency = this.extractCurrency(text);

    return result;
  }

  private async extractCustomerName(shopId: string, text: string) {
    const words = text.toLowerCase().split(' ');
    let customerName = '';

    for (let i = 0; i < words.length; i++) {
      const word = words[i];
      if (word.includes('ga') || word.includes('akaga') || word.includes('opaga')) {
        customerName = word.replace(/ga|akaga|opaga/g, '').trim();
        if (i > 0 && words[i - 1].length > 2) {
          customerName = words[i - 1] + ' ' + customerName;
        }
        break;
      }
    }

    if (!customerName && words.length > 0) {
      customerName = words[0];
    }

    const customers = await this.customersService.fuzzySearch(shopId, customerName, 5);

    return {
      customer: customers.length > 0 && customers[0].matchScore >= 90 ? customers[0] : null,
      candidates: customers,
      confidence: customers.length > 0 ? customers[0].matchScore : 0,
    };
  }

  private extractAmount(text: string): number | null {
    const numberWords = {
      'bir': 1, 'ikki': 2, 'uch': 3, 'to\'rt': 4, 'besh': 5,
      'olti': 6, 'yetti': 7, 'sakkiz': 8, 'to\'qqiz': 9, 'o\'n': 10,
      'yuz': 100, 'ming': 1000, 'million': 1000000, 'milliard': 1000000000,
      'yigirma': 20, 'o\'ttiz': 30, 'qirq': 40, 'ellik': 50,
      'oltmish': 60, 'yetmish': 70, 'sakson': 80, 'to\'qson': 90,
      'yarim': 0.5,
    };

    const lowerText = text.toLowerCase();
    let amount = 0;
    let currentNumber = 0;

    const digitMatch = lowerText.match(/\d+/g);
    if (digitMatch) {
      return parseInt(digitMatch[0]);
    }

    const words = lowerText.split(' ');
    for (let i = 0; i < words.length; i++) {
      const word = words[i];
      if (numberWords[word]) {
        const value = numberWords[word];
        if (value >= 1000) {
          currentNumber = currentNumber === 0 ? value : currentNumber * value;
          amount += currentNumber;
          currentNumber = 0;
        } else {
          currentNumber += value;
        }
      }
    }

    amount += currentNumber;
    return amount > 0 ? amount : null;
  }

  private extractDescription(text: string): string | null {
    const descPatterns = [/uchun(.+?)(?:qarz|berdi|oldi|$)/i, /,(.+?)(?:qarz|berdi|$)/i];
    for (const pattern of descPatterns) {
      const match = text.match(pattern);
      if (match) return match[1].trim();
    }
    return null;
  }

  private extractDueDate(text: string): Date | null {
    const lowerText = text.toLowerCase();
    const now = new Date();

    if (lowerText.includes('haftadan keyin')) {
      now.setDate(now.getDate() + 7);
      return now;
    }
    if (lowerText.includes('oy oxirida')) {
      now.setMonth(now.getMonth() + 1, 0);
      return now;
    }

    const daysMatch = lowerText.match(/(\d+)\s*kundan\s*keyin/);
    if (daysMatch) {
      now.setDate(now.getDate() + parseInt(daysMatch[1]));
      return now;
    }

    return null;
  }

  private extractCurrency(text: string): string {
    const lowerText = text.toLowerCase();
    if (lowerText.includes('dollar') || lowerText.includes('usd')) {
      return 'USD';
    }
    return 'UZS';
  }
}
