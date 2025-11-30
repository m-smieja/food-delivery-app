import { Controller, Get, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { MenuService } from './menu.service';

@ApiTags('menu')
@Controller('menu')
export class MenuController {
  constructor(private readonly menuService: MenuService) {}

  @Get('restaurant/:id')
  @ApiOperation({ summary: 'Pobierz menu restauracji' })
  async getRestaurantMenu(@Param('id') id: string) {
    return this.menuService.getRestaurantMenu(+id);
  }

  @Get('categories')
  @ApiOperation({ summary: 'Pobierz kategorie menu' })
  async getCategories() {
    return this.menuService.getCategories();
  }

  @Get('dish/:id')
  @ApiOperation({ summary: 'Pobierz szczegóły dania' })
  async getDish(@Param('id') id: string) {
    return this.menuService.getDish(+id);
  }
}