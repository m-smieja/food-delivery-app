import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('courier', { schema: 'food_app' })
export class Courier {
  @PrimaryGeneratedColumn()
  courier_id: number;

  @Column()
  first_name: string;

  @Column()
  last_name: string;

  @Column()
  phone_number: string;

  @Column()
  courier_status_id: number;
}