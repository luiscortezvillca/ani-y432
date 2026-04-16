import { Module } from '@nestjs/common';
import { HelloGraphqlResolver } from './hello-graphql.resolver';
import { HelloGraphqlService } from './hello-graphql.service';

@Module({
  providers: [HelloGraphqlResolver, HelloGraphqlService],
})
export class HelloGraphqlModule {}
