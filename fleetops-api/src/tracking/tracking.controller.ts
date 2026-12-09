import { Controller, Get, Post, Body, Param, Delete } from '@nestjs/common';
import { TrackingService } from './tracking.service';
import { CreateTrackingDto } from './dto/create-tracking.dto';

@Controller('tracking')
export class TrackingController {
  constructor(private readonly trackingService: TrackingService) {}

  @Post()
  create(@Body() data: CreateTrackingDto) {
    return this.trackingService.create(data);
  }

  @Get()
  findAll() {
    return this.trackingService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.trackingService.findOne(id);
  }

  @Get('delivery/:deliveryId')
  findByDelivery(@Param('deliveryId') deliveryId: string) {
    return this.trackingService.findByDelivery(deliveryId);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.trackingService.remove(id);
  }
}
