import { Injectable, NotFoundException } from '@nestjs/common';
import { CreateHelloDto, UpdateHelloDto } from './hello.dto';

export interface Hello {
  id: number;
  name: string;
  greeting: string;
}

@Injectable()
export class HelloService {
  private items: Hello[] = [];
  private idCounter = 1;

  findAll(): Hello[] {
    return this.items;
  }

  findOne(id: number): Hello {
    const item = this.items.find((i) => i.id === id);
    if (!item) {
      throw new NotFoundException(`Hello #${id} not found`);
    }
    return item;
  }

  create(dto: CreateHelloDto): Hello {
    const item: Hello = {
      id: this.idCounter++,
      name: dto.name,
      greeting: `Hello, ${dto.name}!`,
    };
    this.items.push(item);
    return item;
  }

  update(id: number, dto: UpdateHelloDto): Hello {
    const item = this.findOne(id);
    item.name = dto.name;
    item.greeting = `Hello, ${dto.name}!`;
    return item;
  }

  remove(id: number): void {
    const index = this.items.findIndex((i) => i.id === id);
    if (index === -1) {
      throw new NotFoundException(`Hello #${id} not found`);
    }
    this.items.splice(index, 1);
  }
}
