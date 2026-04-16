import { Injectable, NotFoundException } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';
import { CreateHelloPostDto, UpdateHelloPostDto } from './hello-rest-postgres.dto';

@Injectable()
export class HelloRestPostgresService {
  constructor(private readonly prisma: PrismaService) {}

  async create(dto: CreateHelloPostDto) {
    return this.prisma.helloPost.create({ data: dto });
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

  async update(id: number, dto: UpdateHelloPostDto) {
    await this.findOne(id);
    return this.prisma.helloPost.update({ where: { id }, data: dto });
  }

  async remove(id: number) {
    await this.findOne(id);
    return this.prisma.helloPost.update({
      where: { id },
      data: { isActive: false },
    });
  }
}
