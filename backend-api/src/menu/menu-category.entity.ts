import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('menu_category', { schema: 'food_app' })
export class MenuCategory {
  @PrimaryGeneratedColumn()
  menu_category_id: number;

  @Column()
  name: string;
}
