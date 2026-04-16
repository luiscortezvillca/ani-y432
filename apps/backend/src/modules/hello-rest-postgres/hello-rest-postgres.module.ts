import { Module } from '@nestjs/common';
import { HelloRestPostgresController } from './hello-rest-postgres.controller';
import { HelloRestPostgresService } from './hello-rest-postgres.service';

@Module({
  controllers: [HelloRestPostgresController],
  providers: [HelloRestPostgresService],
})
export class HelloRestPostgresModule {}
