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
