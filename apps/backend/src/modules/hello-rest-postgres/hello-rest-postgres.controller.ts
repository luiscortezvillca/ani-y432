import { Body, Controller, Delete, Get, Param, ParseIntPipe, Patch, Post } from '@nestjs/common';
import { ApiOperation, ApiTags } from '@nestjs/swagger';
import { CreateHelloPostDto, UpdateHelloPostDto } from './hello-rest-postgres.dto';
import { HelloRestPostgresService } from './hello-rest-postgres.service';

@ApiTags('hello-rest-postgres')
@Controller('hello-rest-postgres')
export class HelloRestPostgresController {
  constructor(private readonly service: HelloRestPostgresService) {}

  @Post()
  @ApiOperation({ summary: 'Create a hello post' })
  create(@Body() dto: CreateHelloPostDto) {
    return this.service.create(dto);
  }

  @Get()
  @ApiOperation({ summary: 'Get all active hello posts' })
  findAll() {
    return this.service.findAll();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get a hello post by id' })
  findOne(@Param('id', ParseIntPipe) id: number) {
    return this.service.findOne(id);
  }

  @Patch(':id')
  @ApiOperation({ summary: 'Update a hello post' })
  update(@Param('id', ParseIntPipe) id: number, @Body() dto: UpdateHelloPostDto) {
    return this.service.update(id, dto);
  }

  @Delete(':id')
  @ApiOperation({ summary: 'Soft delete a hello post' })
  remove(@Param('id', ParseIntPipe) id: number) {
    return this.service.remove(id);
  }
}
