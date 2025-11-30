import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Dish } from './dish.entity';
import { MenuCategory } from './menu-category.entity';

@Injectable()
export class MenuService {
  constructor(
    @InjectRepository(Dish)
    private dishRepo: Repository<Dish>,
    @InjectRepository(MenuCategory)
    private categoryRepo: Repository<MenuCategory>,
  ) {}

  async getRestaurantMenu(restaurantId: number) {
    const dishes = await this.dishRepo.find({
      where: { restaurant_id: restaurantId },
      relations: ['menuCategory'],
    });

    const grouped = dishes.reduce((acc, dish) => {
      const categoryName = dish.menuCategory.name;
      if (!acc[categoryName]) {
        acc[categoryName] = [];
      }
      acc[categoryName].push(dish);
      return acc;
    }, {});

    return {
      restaurant_id: restaurantId,
      menu: grouped,
    };
  }

  async getCategories() {
    return this.categoryRepo.find();
  }

  async getDish(id: number) {
    return this.dishRepo.findOne({
      where: { dish_id: id },
      relations: ['menuCategory'],
    });
  }
}