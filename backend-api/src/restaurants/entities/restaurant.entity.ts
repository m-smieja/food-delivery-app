import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, ManyToMany, JoinTable, JoinColumn } from 'typeorm';
import { Owner } from './owner.entity';
import { Address } from './address.entity';
import { CuisineCategory } from './cuisine-category.entity';

@Entity('restaurant', { schema: 'food_app' })
export class Restaurant {
  @PrimaryGeneratedColumn()
  restaurant_id: number;

  @Column()
  owner_id: number;

  @Column()
  address_id: number;

  @Column()
  name: string;

  @Column()
  opening_hours: string;

  @Column('decimal', { precision: 10, scale: 2 })
  minimum_order_value: number;

  @Column()
  delivery_zone: string;

  @ManyToOne(() => Owner)
  @JoinColumn({ name: 'owner_id' })
  owner: Owner;

  @ManyToOne(() => Address)
  @JoinColumn({ name: 'address_id' })
  address: Address;

  @ManyToMany(() => CuisineCategory)
  @JoinTable({
    name: 'restaurant_cuisinecategory',
    schema: 'food_app',
    joinColumn: { name: 'restaurant_id' },
    inverseJoinColumn: { name: 'cuisine_category_id' },
  })
  cuisineCategories: CuisineCategory[];
}