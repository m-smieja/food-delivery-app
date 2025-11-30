import { NestFactory } from '@nestjs/core';
import { ValidationPipe } from '@nestjs/common';
import { SwaggerModule, DocumentBuilder } from '@nestjs/swagger';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  // Globalna walidacja
  app.useGlobalPipes(new ValidationPipe({
    whitelist: true,
    forbidNonWhitelisted: true,
    transform: true,
  }));

  // CORS dla Flutter
  app.enableCors();

  // Prefix API
  app.setGlobalPrefix('api');

  // Swagger dokumentacja
  const config = new DocumentBuilder()
    .setTitle('Food Delivery API')
    .setDescription('REST API dla aplikacji Food Delivery')
    .setVersion('1.0')
    .addTag('restaurants')
    .addTag('menu')
    .addTag('orders')
    .build();
  
  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api/docs', app, document);

  const port = process.env.PORT || 3000;
  await app.listen(port);
  
  console.log(`🚀 Backend działa na: http://localhost:${port}`);
  console.log(`📚 Swagger docs: http://localhost:${port}/api/docs`);
}

bootstrap();