import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { MenuCategory } from './menu-category.entity';

@Entity('dish', { schema: 'food_app' })
export class Dish {
  @PrimaryGeneratedColumn()
  dish_id: number;

  @Column()
  restaurant_id: number;

  @Column()
  menu_category_id: number;

  @Column()
  name: string;

  @Column('decimal', { precision: 10, scale: 2 })
  price: number;

  @ManyToOne(() => MenuCategory)
  @JoinColumn({ name: 'menu_category_id' })
  menuCategory: MenuCategory;
}