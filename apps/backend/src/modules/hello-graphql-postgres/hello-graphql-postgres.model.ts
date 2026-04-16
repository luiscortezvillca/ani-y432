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
