import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { OrdersService } from './orders.service';
import { CreateOrderDto } from './dto/create-order.dto';

@ApiTags('orders')
@Controller('orders')
export class OrdersController {
  constructor(private readonly ordersService: OrdersService) {}

  @Post()
  @ApiOperation({ summary: 'Złóż zamówienie' })
  async createOrder(@Body() createOrderDto: CreateOrderDto) {
    return this.ordersService.createOrder(createOrderDto);
  }

  @Get('history/:customerId')
  @ApiOperation({ summary: 'Historia zamówień klienta' })
  async getHistory(@Param('customerId') customerId: string) {
    return this.ordersService.getOrderHistory(+customerId);
  }

  @Get('statuses/all')
  @ApiOperation({ summary: 'Wszystkie statusy zamówień' })
  async getStatuses() {
    return this.ordersService.getAllStatuses();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Szczegóły zamówienia' })
  async getOrder(@Param('id') id: string) {
    return this.ordersService.getOrderDetails(+id);
  }
}