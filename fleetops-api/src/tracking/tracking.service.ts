import { Injectable, NotFoundException } from '@nestjs/common';
import { Prisma } from '@prisma/client';
import { DatabaseService } from '../database/database.service';
import { CreateTrackingDto } from './dto/create-tracking.dto';

@Injectable()
export class TrackingService {
  constructor(private readonly prisma: DatabaseService) {}

  create(data: CreateTrackingDto) {
    return this.prisma.trackingRecord.create({
      data: data as unknown as Prisma.TrackingRecordCreateInput,
    });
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
