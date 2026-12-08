import { Injectable, NotFoundException } from '@nestjs/common';
import { DatabaseService } from '../database/database.service';

@Injectable()
export class DeliveriesService {
  constructor(private readonly prisma: DatabaseService) {}

  create(data: any) {
    return this.prisma.delivery.create({ data });
  }

  findAll() {
    return this.prisma.delivery.findMany({
      include: {
        customer: true,
        driver: true,
        vehicle: true,
        trackingRecords: true,
      },
    });
  }

  async findOne(id: string) {
    const delivery = await this.prisma.delivery.findUnique({
      where: { id },
      include: {
        customer: true,
        driver: true,
        vehicle: true,
        trackingRecords: true,
      },
    });

    if (!delivery) throw new NotFoundException('Delivery not found');
    return delivery;
  }

  async update(id: string, data: any) {
    await this.findOne(id);
    return this.prisma.delivery.update({ where: { id }, data });
  }

  async remove(id: string) {
    await this.findOne(id);
    return this.prisma.delivery.delete({ where: { id } });
  }
}