import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { OrdersController } from './orders.controller';
import { OrdersService } from './orders.service';
import { FoodOrder } from './entities/food-order.entity';
import { Customer } from './entities/customer.entity';
import { OrderStatus } from './entities/order-status.entity';
import { Courier } from './entities/courier.entity';

@Module({
  imports: [TypeOrmModule.forFeature([FoodOrder, Customer, OrderStatus, Courier])],
  controllers: [OrdersController],
  providers: [OrdersService],
})
export class OrdersModule {}