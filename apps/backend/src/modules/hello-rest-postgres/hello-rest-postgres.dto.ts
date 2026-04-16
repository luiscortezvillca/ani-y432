import { ApiProperty, PartialType } from '@nestjs/swagger';
import { IsNotEmpty, IsString } from 'class-validator';

export class CreateHelloPostDto {
  @ApiProperty({ example: 'Hello World' })
  @IsString()
  @IsNotEmpty()
  value: string;
}

export class UpdateHelloPostDto extends PartialType(CreateHelloPostDto) {}
