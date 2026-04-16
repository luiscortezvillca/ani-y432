import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  ParseIntPipe,
  Patch,
  Post,
} from '@nestjs/common';
import { ApiOperation, ApiParam, ApiResponse, ApiTags } from '@nestjs/swagger';
import { CreateHelloDto, UpdateHelloDto } from './hello.dto';
import { HelloService } from './hello.service';

@ApiTags('Hello')
@Controller('hello')
export class HelloController {
  constructor(private readonly helloService: HelloService) {}

  @Get()
  @ApiOperation({ summary: 'Get all greetings' })
  findAll() {
    return this.helloService.findAll();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get a greeting by id' })
  @ApiParam({ name: 'id', type: Number })
  @ApiResponse({ status: 404, description: 'Not found' })
  findOne(@Param('id', ParseIntPipe) id: number) {
    return this.helloService.findOne(id);
  }

  @Post()
  @ApiOperation({ summary: 'Create a greeting' })
  @ApiResponse({ status: 201, description: 'Created' })
  create(@Body() dto: CreateHelloDto) {
    return this.helloService.create(dto);
  }

  @Patch(':id')
  @ApiOperation({ summary: 'Update a greeting' })
  @ApiParam({ name: 'id', type: Number })
  @ApiResponse({ status: 404, description: 'Not found' })
  update(@Param('id', ParseIntPipe) id: number, @Body() dto: UpdateHelloDto) {
    return this.helloService.update(id, dto);
  }

  @Delete(':id')
  @HttpCode(HttpStatus.NO_CONTENT)
  @ApiOperation({ summary: 'Delete a greeting' })
  @ApiParam({ name: 'id', type: Number })
  @ApiResponse({ status: 204, description: 'Deleted' })
  @ApiResponse({ status: 404, description: 'Not found' })
  remove(@Param('id', ParseIntPipe) id: number) {
    this.helloService.remove(id);
  }
}
