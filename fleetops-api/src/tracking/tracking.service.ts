import { Injectable, NotFoundException } from '@nestjs/common';
import { DatabaseService } from '../database/database.service';

@Injectable()
export class TrackingService {
  constructor(private readonly prisma: DatabaseService) {}

  create(data: any) {
    return this.prisma.trackingRecord.create({ data });
  }

  findAll() {
    return this.prisma.trackingRecord.findMany({
      include: { delivery: true },
      orderBy: { recordedAt: 'desc' },
    });
  }

  async findOne(id: string) {
    const record = await this.prisma.trackingRecord.findUnique({
      where: { id },
      include: { delivery: true },
    });

    if (!record) throw new NotFoundException('Tracking record not found');
    return record;
  }

  async findByDelivery(deliveryId: string) {
    return this.prisma.trackingRecord.findMany({
      where: { deliveryId },
      orderBy: { recordedAt: 'desc' },
    });
  }

  async remove(id: string) {
    await this.findOne(id);
    return this.prisma.trackingRecord.delete({ where: { id } });
  }
}