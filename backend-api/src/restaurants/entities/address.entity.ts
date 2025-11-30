import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('address', { schema: 'food_app' })
export class Address {
  @PrimaryGeneratedColumn()
  address_id: number;

  @Column()
  street: string;

  @Column()
  city: string;

  @Column()
  postal_code: string;

  @Column({ type: 'text', nullable: true })
  additional_info: string;
}