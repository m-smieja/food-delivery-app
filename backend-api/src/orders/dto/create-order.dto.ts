import { IsInt, IsString, IsArray, ValidateNested, IsOptional } from 'class-validator';
import { Type } from 'class-transformer';
import { ApiProperty } from '@nestjs/swagger';

class OrderItemDto {
  @ApiProperty()
  @IsInt()
  dish_id: number;

  @ApiProperty()
  @IsInt()
  quantity: number;
}

export class CreateOrderDto {
  @ApiProperty()
  @IsInt()
  customer_id: number;

  @ApiProperty()
  @IsInt()
  address_id: number;

  @ApiProperty()
  @IsInt()
  restaurant_id: number;

  @ApiProperty()
  @IsString()
  payment_method: string;

  @ApiProperty({ required: false })
  @IsString()
  @IsOptional()  // ← DODAJ TO
  special_notes?: string;

  @ApiProperty({ type: [OrderItemDto] })
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => OrderItemDto)
  items: OrderItemDto[];
}