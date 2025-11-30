import { Injectable, BadRequestException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { InjectDataSource } from '@nestjs/typeorm';
import { Repository, DataSource } from 'typeorm';
import { FoodOrder } from './entities/food-order.entity';
import { OrderStatus } from './entities/order-status.entity';
import { CreateOrderDto } from './dto/create-order.dto';

@Injectable()
export class OrdersService {
  constructor(
    @InjectRepository(FoodOrder)
    private orderRepo: Repository<FoodOrder>,
    @InjectRepository(OrderStatus)
    private statusRepo: Repository<OrderStatus>,
    @InjectDataSource()
    private dataSource: DataSource,
  ) {}

  async createOrder(createOrderDto: CreateOrderDto) {
    const { customer_id, address_id, restaurant_id, payment_method, special_notes, items } = createOrderDto;

    // Konwersja items do JSON dla PostgreSQL
    const itemsJson = JSON.stringify(items);

    try {
      // WYWOŁANIE FUNKCJI f_zloz_zamowienie z bazy danych
      const result = await this.dataSource.query(
        `SELECT food_app.f_zloz_zamowienie($1, $2, $3, $4, $5, $6::jsonb) as order_id`,
        [customer_id, address_id, restaurant_id, special_notes, payment_method, itemsJson]
      );

      const orderId = result[0].order_id;

      return {
        order_id: orderId,
        message: 'Zamówienie zostało złożone pomyślnie',
      };
    } catch (error) {
      if (error.message.includes('Minimalna kwota')) {
        throw new BadRequestException(error.message);
      }
      throw error;
    }
  }

  async getOrderHistory(customerId: number) {
    return this.orderRepo.find({
      where: { customer_id: customerId },
      relations: ['status'],
      order: { created_at: 'DESC' },
    });
  }

  async getOrderDetails(orderId: number) {
    return this.orderRepo.findOne({
      where: { order_id: orderId },
      relations: ['status', 'customer', 'courier'],
    });
  }

  async getAllStatuses() {
    return this.statusRepo.find();
  }
}