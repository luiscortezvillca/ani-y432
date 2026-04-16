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
