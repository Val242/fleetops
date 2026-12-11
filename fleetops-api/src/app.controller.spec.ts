import { Test, TestingModule } from '@nestjs/testing';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { beforeEach, describe, it } from 'node:test';

describe('AppController', () => {
  let appController: AppController;

  beforeEach(async () => {
    const app: TestingModule = await Test.createTestingModule({
      controllers: [AppController],
      providers: [AppService],
    }).compile();

    appController = app.get<AppController>(AppController);
  });

  describe('root', () => {
    it('should return the FleetOps welcome message', () => {
      expect(appController.getHello()).toBe(
        'Welcome to FleetOps! Proudly developed by Ebong Valentine. Building smarter fleet management, one delivery at a time.',
      );
    });
  });
});
