import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { RestaurantsController } from './restaurants.controller';
import { RestaurantsService } from './restaurants.service';
import { Restaurant } from './entities/restaurant.entity';
import { Owner } from './entities/owner.entity';
import { Address } from './entities/address.entity';
import { CuisineCategory } from './entities/cuisine-category.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Restaurant, Owner, Address, CuisineCategory])],
  controllers: [RestaurantsController],
  providers: [RestaurantsService],
})
export class RestaurantsModule {}