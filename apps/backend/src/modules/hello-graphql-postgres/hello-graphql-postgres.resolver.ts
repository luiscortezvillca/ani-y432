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
