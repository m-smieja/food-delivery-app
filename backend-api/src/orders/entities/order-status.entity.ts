import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('order_status', { schema: 'food_app' })
export class OrderStatus {
  @PrimaryGeneratedColumn()
  order_status_id: number;

  @Column()
  status_name: string;
}