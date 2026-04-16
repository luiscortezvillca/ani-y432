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
