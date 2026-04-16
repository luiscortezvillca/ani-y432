#!/bin/bash
# Generates all hello demo modules and registers them in app.module.ts

set -e

BACKEND_DIR="apps/backend/src"

# Create directories
mkdir -p "$BACKEND_DIR/modules/hello"
mkdir -p "$BACKEND_DIR/modules/hello-graphql"
mkdir -p "$BACKEND_DIR/modules/hello-rest-postgres"
mkdir -p "$BACKEND_DIR/modules/hello-graphql-postgres"

# ============================================================
# hello (REST in-memory)
# ============================================================

cat > "$BACKEND_DIR/modules/hello/hello.dto.ts" << 'EOF'
import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsNotEmpty, IsString } from 'class-validator';

export class CreateHelloDto {
  @ApiProperty({ example: 'Oscar' })
  @IsString()
  @IsNotEmpty()
  name: string;
}

export class UpdateHelloDto {
  @ApiPropertyOptional({ example: 'Oscar' })
  @IsString()
  @IsNotEmpty()
  name: string;
}
EOF

cat > "$BACKEND_DIR/modules/hello/hello.service.ts" << 'EOF'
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
EOF

cat > "$BACKEND_DIR/modules/hello/hello.controller.ts" << 'EOF'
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
EOF

cat > "$BACKEND_DIR/modules/hello/hello.module.ts" << 'EOF'
import { Module } from '@nestjs/common';
import { HelloController } from './hello.controller';
import { HelloService } from './hello.service';

@Module({
  controllers: [HelloController],
  providers: [HelloService],
})
export class HelloModule {}
EOF

# ============================================================
# hello-graphql (GraphQL in-memory)
# ============================================================

cat > "$BACKEND_DIR/modules/hello-graphql/hello-graphql.model.ts" << 'EOF'
import { Field, Int, ObjectType } from '@nestjs/graphql';

@ObjectType()
export class HelloGraphql {
  @Field(() => Int)
  id: number;

  @Field()
  name: string;

  @Field()
  greeting: string;
}
EOF

cat > "$BACKEND_DIR/modules/hello-graphql/hello-graphql.input.ts" << 'EOF'
import { Field, InputType } from '@nestjs/graphql';
import { IsNotEmpty, IsString } from 'class-validator';

@InputType()
export class CreateHelloInput {
  @Field()
  @IsString()
  @IsNotEmpty()
  name: string;
}

@InputType()
export class UpdateHelloInput {
  @Field()
  @IsString()
  @IsNotEmpty()
  name: string;
}
EOF

cat > "$BACKEND_DIR/modules/hello-graphql/hello-graphql.service.ts" << 'EOF'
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
EOF

cat > "$BACKEND_DIR/modules/hello-graphql/hello-graphql.resolver.ts" << 'EOF'
import { Args, Int, Mutation, Query, Resolver } from '@nestjs/graphql';
import { CreateHelloInput, UpdateHelloInput } from './hello-graphql.input';
import { HelloGraphql } from './hello-graphql.model';
import { HelloGraphqlService } from './hello-graphql.service';

@Resolver(() => HelloGraphql)
export class HelloGraphqlResolver {
  constructor(private readonly helloService: HelloGraphqlService) {}

  @Query(() => [HelloGraphql], { name: 'hellos' })
  findAll(): HelloGraphql[] {
    return this.helloService.findAll();
  }

  @Query(() => HelloGraphql, { name: 'hello' })
  findOne(@Args('id', { type: () => Int }) id: number): HelloGraphql {
    return this.helloService.findOne(id);
  }

  @Mutation(() => HelloGraphql)
  createHello(@Args('input') input: CreateHelloInput): HelloGraphql {
    return this.helloService.create(input);
  }

  @Mutation(() => HelloGraphql)
  updateHello(
    @Args('id', { type: () => Int }) id: number,
    @Args('input') input: UpdateHelloInput,
  ): HelloGraphql {
    return this.helloService.update(id, input);
  }

  @Mutation(() => Boolean)
  removeHello(@Args('id', { type: () => Int }) id: number): boolean {
    return this.helloService.remove(id);
  }
}
EOF

cat > "$BACKEND_DIR/modules/hello-graphql/hello-graphql.module.ts" << 'EOF'
import { Module } from '@nestjs/common';
import { HelloGraphqlResolver } from './hello-graphql.resolver';
import { HelloGraphqlService } from './hello-graphql.service';

@Module({
  providers: [HelloGraphqlResolver, HelloGraphqlService],
})
export class HelloGraphqlModule {}
EOF

# ============================================================
# hello-rest-postgres (REST + Prisma)
# ============================================================

cat > "$BACKEND_DIR/modules/hello-rest-postgres/hello-rest-postgres.dto.ts" << 'EOF'
import { ApiProperty, PartialType } from '@nestjs/swagger';
import { IsNotEmpty, IsString } from 'class-validator';

export class CreateHelloPostDto {
  @ApiProperty({ example: 'Hello World' })
  @IsString()
  @IsNotEmpty()
  value: string;
}

export class UpdateHelloPostDto extends PartialType(CreateHelloPostDto) {}
EOF

cat > "$BACKEND_DIR/modules/hello-rest-postgres/hello-rest-postgres.service.ts" << 'EOF'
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
EOF

cat > "$BACKEND_DIR/modules/hello-rest-postgres/hello-rest-postgres.controller.ts" << 'EOF'
import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  ParseIntPipe,
  Patch,
  Post,
} from '@nestjs/common';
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
EOF

cat > "$BACKEND_DIR/modules/hello-rest-postgres/hello-rest-postgres.module.ts" << 'EOF'
import { Module } from '@nestjs/common';
import { HelloRestPostgresController } from './hello-rest-postgres.controller';
import { HelloRestPostgresService } from './hello-rest-postgres.service';

@Module({
  controllers: [HelloRestPostgresController],
  providers: [HelloRestPostgresService],
})
export class HelloRestPostgresModule {}
EOF

# ============================================================
# hello-graphql-postgres (GraphQL + Prisma)
# ============================================================

cat > "$BACKEND_DIR/modules/hello-graphql-postgres/hello-graphql-postgres.model.ts" << 'EOF'
import { Field, Int, ObjectType } from '@nestjs/graphql';

@ObjectType()
export class HelloPostModel {
  @Field(() => Int)
  id: number;

  @Field()
  value: string;

  @Field()
  isActive: boolean;

  @Field()
  createdAt: Date;

  @Field()
  updatedAt: Date;
}
EOF

cat > "$BACKEND_DIR/modules/hello-graphql-postgres/hello-graphql-postgres.input.ts" << 'EOF'
import { Field, InputType } from '@nestjs/graphql';
import { IsNotEmpty, IsOptional, IsString } from 'class-validator';

@InputType()
export class CreateHelloPostInput {
  @Field()
  @IsString()
  @IsNotEmpty()
  value: string;
}

@InputType()
export class UpdateHelloPostInput {
  @Field({ nullable: true })
  @IsString()
  @IsOptional()
  value?: string;
}
EOF

cat > "$BACKEND_DIR/modules/hello-graphql-postgres/hello-graphql-postgres.service.ts" << 'EOF'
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
EOF

cat > "$BACKEND_DIR/modules/hello-graphql-postgres/hello-graphql-postgres.resolver.ts" << 'EOF'
import { Args, Int, Mutation, Query, Resolver } from '@nestjs/graphql';
import { CreateHelloPostInput, UpdateHelloPostInput } from './hello-graphql-postgres.input';
import { HelloGraphqlPostgresService } from './hello-graphql-postgres.service';
import { HelloPostModel } from './hello-graphql-postgres.model';

@Resolver(() => HelloPostModel)
export class HelloGraphqlPostgresResolver {
  constructor(private readonly service: HelloGraphqlPostgresService) {}

  @Mutation(() => HelloPostModel)
  async createHelloPost(@Args('input') input: CreateHelloPostInput) {
    return this.service.create(input);
  }

  @Query(() => [HelloPostModel], { name: 'helloPosts' })
  async findAll() {
    return this.service.findAll();
  }

  @Query(() => HelloPostModel, { name: 'helloPost' })
  async findOne(@Args('id', { type: () => Int }) id: number) {
    return this.service.findOne(id);
  }

  @Mutation(() => HelloPostModel)
  async updateHelloPost(
    @Args('id', { type: () => Int }) id: number,
    @Args('input') input: UpdateHelloPostInput,
  ) {
    return this.service.update(id, input);
  }

  @Mutation(() => HelloPostModel)
  async removeHelloPost(@Args('id', { type: () => Int }) id: number) {
    return this.service.remove(id);
  }
}
EOF

cat > "$BACKEND_DIR/modules/hello-graphql-postgres/hello-graphql-postgres.module.ts" << 'EOF'
import { Module } from '@nestjs/common';
import { HelloGraphqlPostgresResolver } from './hello-graphql-postgres.resolver';
import { HelloGraphqlPostgresService } from './hello-graphql-postgres.service';

@Module({
  providers: [HelloGraphqlPostgresResolver, HelloGraphqlPostgresService],
})
export class HelloGraphqlPostgresModule {}
EOF

# ============================================================
# Update app.module.ts
# ============================================================

cat > "$BACKEND_DIR/app.module.ts" << 'EOF'
import { ApolloServerPluginLandingPageLocalDefault } from '@apollo/server/plugin/landingPage/default';
import { ApolloDriver, ApolloDriverConfig } from '@nestjs/apollo';
import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { GraphQLModule } from '@nestjs/graphql';
import { join } from 'node:path';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { HelloGraphqlModule } from './modules/hello-graphql/hello-graphql.module';
import { HelloGraphqlPostgresModule } from './modules/hello-graphql-postgres/hello-graphql-postgres.module';
import { HelloModule } from './modules/hello/hello.module';
import { HelloRestPostgresModule } from './modules/hello-rest-postgres/hello-rest-postgres.module';
import { PrismaModule } from './prisma/prisma.module';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    PrismaModule,
    GraphQLModule.forRoot<ApolloDriverConfig>({
      driver: ApolloDriver,
      autoSchemaFile: join(process.cwd(), 'src/schema.gql'),
      sortSchema: true,
      playground: false,
      plugins: [ApolloServerPluginLandingPageLocalDefault()],
    }),
    HelloModule,
    HelloGraphqlModule,
    HelloRestPostgresModule,
    HelloGraphqlPostgresModule,
  ],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
EOF

echo "✓ Hello modules created and registered in app.module.ts."
echo ""
echo "⚠ Manual steps required:"
echo "  1. Ensure the HelloPost model exists in apps/backend/prisma/schema.prisma:"
echo ""
echo "     model HelloPost {"
echo "       id        Int      @id @default(autoincrement())"
echo "       value     String"
echo "       isActive  Boolean  @default(true)"
echo "       createdAt DateTime @default(now())"
echo "       updatedAt DateTime @updatedAt"
echo "     }"
echo ""
echo "  2. Run: pnpm --filter backend prisma:migrate"
