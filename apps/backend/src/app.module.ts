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
