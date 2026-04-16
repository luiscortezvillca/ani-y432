import { Injectable, NotFoundException } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';
import { CreateHelloPostInput, UpdateHelloPostInput } from './hello-graphql-postgres.input';

@Injectable()
export class HelloGraphqlPostgresService {
  constructor(private readonly prisma: PrismaService) {}

  async create(input: CreateHelloPostInput) {
    return this.prisma.helloPost.create({ data: input });
  }

  async findAll() {
    return this.prisma.helloPost.findMany({ where: { isActive: true } });
  }

  async findOne(id: number) {
    const item = await this.prisma.helloPost.findUnique({ where: { id } });
    if (!item || !item.isActive) {
      throw new NotFoundException(`HelloPost #${id} not found`);
    }
    return item;
  }

  async update(id: number, input: UpdateHelloPostInput) {
    await this.findOne(id);
    return this.prisma.helloPost.update({ where: { id }, data: input });
  }

  async remove(id: number) {
    await this.findOne(id);
    return this.prisma.helloPost.update({
      where: { id },
      data: { isActive: false },
    });
  }
}
