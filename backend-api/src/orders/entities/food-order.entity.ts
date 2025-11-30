import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { Customer } from './customer.entity';
import { OrderStatus } from './order-status.entity';
import { Courier } from './courier.entity';

@Entity('food_order', { schema: 'food_app' })
export class FoodOrder {
  @PrimaryGeneratedColumn()
  order_id: number;

  @Column()
  customer_id: number;

  @Column()
  address_id: number;

  @Column()
  restaurant_id: number;

  @Column()
  status_id: number;

  @Column({ nullable: true })
  courier_id: number;

  @Column('decimal', { precision: 10, scale: 2 })
  total_amount: number;

  @Column()
  payment_method: string;

  @Column({ type: 'text', nullable: true })
  special_notes: string;

  @Column({ type: 'timestamptz' })
  created_at: Date;

  @ManyToOne(() => Customer)
  @JoinColumn({ name: 'customer_id' })
  customer: Customer;

  @ManyToOne(() => OrderStatus)
  @JoinColumn({ name: 'status_id' })
  status: OrderStatus;

  @ManyToOne(() => Courier)
  @JoinColumn({ name: 'courier_id' })
  courier: Courier;
}