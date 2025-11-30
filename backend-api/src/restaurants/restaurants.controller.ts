import { Controller, Get, Param, Query } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiQuery } from '@nestjs/swagger';
import { RestaurantsService } from './restaurants.service';

@ApiTags('restaurants')
@Controller('restaurants')
export class RestaurantsController {
  constructor(private readonly restaurantsService: RestaurantsService) {}

  @Get()
  @ApiOperation({ summary: 'Pobierz listę restauracji' })
  @ApiQuery({ name: 'cuisine', required: false })
  async findAll(@Query('cuisine') cuisine?: string) {
    return this.restaurantsService.findAll(cuisine);
  }

  @Get('cuisines')
  @ApiOperation({ summary: 'Pobierz kategorie kuchni' })
  async getCuisines() {
    return this.restaurantsService.getCuisineCategories();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Pobierz szczegóły restauracji' })
  async findOne(@Param('id') id: string) {
    return this.restaurantsService.findOne(+id);
  }
}