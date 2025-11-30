import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Restaurant } from './entities/restaurant.entity';
import { CuisineCategory } from './entities/cuisine-category.entity';

@Injectable()
export class RestaurantsService {
  constructor(
    @InjectRepository(Restaurant)
    private restaurantRepo: Repository<Restaurant>,
    @InjectRepository(CuisineCategory)
    private cuisineRepo: Repository<CuisineCategory>,
  ) {}

  async findAll(cuisineFilter?: string) {
    const query = this.restaurantRepo
      .createQueryBuilder('restaurant')
      .leftJoinAndSelect('restaurant.address', 'address')
      .leftJoinAndSelect('restaurant.cuisineCategories', 'cuisine');

    if (cuisineFilter) {
      query.where('cuisine.name = :cuisine', { cuisine: cuisineFilter });
    }

    return query.getMany();
  }

  async findOne(id: number) {
    return this.restaurantRepo.findOne({
      where: { restaurant_id: id },
      relations: ['address', 'owner', 'cuisineCategories'],
    });
  }

  async getCuisineCategories() {
    return this.cuisineRepo.find();
  }
}