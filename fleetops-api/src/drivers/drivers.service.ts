import { Injectable, NotFoundException } from '@nestjs/common';
import { DatabaseService } from '../database/database.service';

@Injectable()
export class DriversService {
  constructor(private readonly prisma: DatabaseService) {}

  create(data: any) {
    return this.prisma.driver.create({ data });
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

  async update(id: string, data: any) {
    await this.findOne(id);
    return this.prisma.driver.update({ where: { id }, data });
  }

  async remove(id: string) {
    await this.findOne(id);
    return this.prisma.driver.delete({ where: { id } });
  }
}