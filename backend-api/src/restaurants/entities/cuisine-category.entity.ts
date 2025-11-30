import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('cuisine_category', { schema: 'food_app' })
export class CuisineCategory {
  @PrimaryGeneratedColumn()
  cuisine_category_id: number;

  @Column()
  name: string;
}
