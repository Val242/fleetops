import { Injectable } from '@nestjs/common';

@Injectable()
export class AppService {
  getHello(): string {
    return 'Welcome to FleetOps! Proudly developed by Ebong Valentine. Building smarter fleet management, one delivery at a time.';
  }
}
