import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('customer', { schema: 'food_app' })
export class Customer {
  @PrimaryGeneratedColumn()
  customer_id: number;

  @Column()
  first_name: string;

  @Column()
  last_name: string;

  @Column()
  phone_number: string;
}