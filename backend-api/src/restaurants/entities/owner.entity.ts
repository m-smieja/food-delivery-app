import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('owner', { schema: 'food_app' })
export class Owner {
  @PrimaryGeneratedColumn()
  owner_id: number;

  @Column()
  name: string;
}