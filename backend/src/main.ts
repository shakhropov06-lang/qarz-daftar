import { NestFactory } from '@nestjs/core';
import { ValidationPipe } from '@nestjs/common';
import { SwaggerModule, DocumentBuilder } from '@nestjs/swagger';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  // Global prefix
  app.setGlobalPrefix(process.env.API_PREFIX || 'api');

  // CORS
  app.enableCors({
    origin: [
      process.env.FRONTEND_URL || 'http://localhost:3001',
      process.env.MOBILE_APP_URL || 'http://localhost:3000',
    ],
    credentials: true,
  });

  // Global validation pipe
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true,
      forbidNonWhitelisted: true,
      transform: true,
      transformOptions: {
        enableImplicitConversion: true,
      },
    }),
  );

  // Swagger documentation
  const config = new DocumentBuilder()
    .setTitle('Zamonaviy Qarz Daftar API')
    .setDescription('Professional qarz boshqaruv tizimi API dokumentatsiyasi')
    .setVersion('1.0')
    .addBearerAuth()
    .addTag('auth', 'Autentifikatsiya')
    .addTag('users', 'Foydalanuvchilar')
    .addTag('shops', "Do'konlar")
    .addTag('customers', 'Mijozlar')
    .addTag('debts', 'Qarzlar')
    .addTag('payments', "To'lovlar")
    .addTag('sms', 'SMS xizmati')
    .addTag('voice', 'Ovoz tanish')
    .addTag('reports', 'Hisobotlar')
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api/docs', app, document);

  const port = process.env.PORT || 3000;
  await app.listen(port);

  console.log(`
    🚀 Zamonaviy Qarz Daftar Backend ishga tushdi!
    
    📝 API: http://localhost:${port}/api
    📚 Swagger Docs: http://localhost:${port}/api/docs
    🗄️  Database: ${process.env.DATABASE_URL ? 'Connected' : 'Not configured'}
    
    Muhit: ${process.env.NODE_ENV || 'development'}
  `);
}

bootstrap();
