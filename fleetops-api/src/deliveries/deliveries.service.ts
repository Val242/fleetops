import { Injectable, NotFoundException } from '@nestjs/common';
import { Prisma } from '@prisma/client';
import { DatabaseService } from '../database/database.service';
import { CreateDeliveryDto } from './dto/create-delivery.dto';
import { UpdateDeliveryDto } from './dto/update-delivery.dto';

@Injectable()
export class DeliveriesService {
  constructor(private readonly prisma: DatabaseService) {}

  create(data: CreateDeliveryDto) {
    return this.prisma.delivery.create({
      data: data as unknown as Prisma.DeliveryCreateInput,
    });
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

  async update(id: string, data: UpdateDeliveryDto) {
    await this.findOne(id);
    return this.prisma.delivery.update({
      where: { id },
      data: data,
    });
  }

  async remove(id: string) {
    await this.findOne(id);
    return this.prisma.delivery.delete({ where: { id } });
  }
}
