import { Injectable, NotFoundException } from '@nestjs/common';
import { Prisma } from '@prisma/client';
import { DatabaseService } from '../database/database.service';
import { CreateDriverDto } from './dto/create-driver.dto';
import { UpdateDriverDto } from './dto/update-driver.dto';

@Injectable()
export class DriversService {
  constructor(private readonly prisma: DatabaseService) {}

  create(data: CreateDriverDto) {
    return this.prisma.driver.create({
      data: data as unknown as Prisma.DriverCreateInput,
    });
  }

  findAll() {
    return this.prisma.driver.findMany({
      include: { user: true, deliveries: true },
    });
  }

  async findOne(id: string) {
    const driver = await this.prisma.driver.findUnique({
      where: { id },
      include: { user: true, deliveries: true },
    });

    if (!driver) throw new NotFoundException('Driver not found');
    return driver;
  }

  async update(id: string, data: UpdateDriverDto) {
    await this.findOne(id);
    return this.prisma.driver.update({
      where: { id },
      data: data,
    });
  }

  async remove(id: string) {
    await this.findOne(id);
    return this.prisma.driver.delete({ where: { id } });
  }
}
