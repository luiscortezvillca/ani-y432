import { Module } from '@nestjs/common';
import { HelloGraphqlPostgresResolver } from './hello-graphql-postgres.resolver';
import { HelloGraphqlPostgresService } from './hello-graphql-postgres.service';

@Module({
  providers: [HelloGraphqlPostgresResolver, HelloGraphqlPostgresService],
})
export class HelloGraphqlPostgresModule {}
