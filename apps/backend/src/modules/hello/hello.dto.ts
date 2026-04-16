import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsNotEmpty, IsString } from 'class-validator';

export class CreateHelloDto {
  @ApiProperty({ example: 'Oscar' })
  @IsString()
  @IsNotEmpty()
  name: string;
}

export class UpdateHelloDto {
  @ApiPropertyOptional({ example: 'Oscar' })
  @IsString()
  @IsNotEmpty()
  name: string;
}
