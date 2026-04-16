import { Injectable, NotFoundException } from '@nestjs/common';
import { CreateHelloInput, UpdateHelloInput } from './hello-graphql.input';
import { HelloGraphql } from './hello-graphql.model';

@Injectable()
export class HelloGraphqlService {
  private items: HelloGraphql[] = [];
  private idCounter = 1;

  findAll(): HelloGraphql[] {
    return this.items;
  }

  findOne(id: number): HelloGraphql {
    const item = this.items.find((i) => i.id === id);
    if (!item) {
      throw new NotFoundException(`Hello #${id} not found`);
    }
    return item;
  }

  create(input: CreateHelloInput): HelloGraphql {
    const item: HelloGraphql = {
      id: this.idCounter++,
      name: input.name,
      greeting: `Hello, ${input.name}!`,
    };
    this.items.push(item);
    return item;
  }

  update(id: number, input: UpdateHelloInput): HelloGraphql {
    const item = this.findOne(id);
    item.name = input.name;
    item.greeting = `Hello, ${input.name}!`;
    return item;
  }

  remove(id: number): boolean {
    const index = this.items.findIndex((i) => i.id === id);
    if (index === -1) {
      throw new NotFoundException(`Hello #${id} not found`);
    }
    this.items.splice(index, 1);
    return true;
  }
}
