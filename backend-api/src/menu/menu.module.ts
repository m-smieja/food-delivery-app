import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { MenuController } from './menu.controller';
import { MenuService } from './menu.service';
import { Dish } from './dish.entity';
import { MenuCategory } from './menu-category.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Dish, MenuCategory])],
  controllers: [MenuController],
  providers: [MenuService],
})
export class MenuModule {}