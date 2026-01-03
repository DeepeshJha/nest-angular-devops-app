import {
  Controller,
  Get,
  Post,
  Put,
  Delete,
  Body,
  Param,
} from '@nestjs/common';
import { AppService } from './app.service';
import type { Todo } from './app.service';

@Controller('api')
export class AppController {
  constructor(private readonly appService: AppService) {}

  @Get('hello')
  getHello(): { message: string } {
    return { message: this.appService.getHello() };
  }

  @Get('todos')
  getAllTodos(): Todo[] {
    return this.appService.getAllTodos();
  }

  @Get('todos/:id')
  getTodoById(@Param('id') id: string): Todo | undefined {
    return this.appService.getTodoById(parseInt(id, 10));
  }

  @Post('todos')
  createTodo(@Body() body: { title: string }): Todo {
    return this.appService.createTodo(body.title);
  }

  @Put('todos/:id')
  updateTodo(
    @Param('id') id: string,
    @Body() updates: Partial<Todo>,
  ): Todo | undefined {
    return this.appService.updateTodo(parseInt(id, 10), updates);
  }

  @Delete('todos/:id')
  deleteTodo(@Param('id') id: string): { message: string } {
    this.appService.deleteTodo(parseInt(id, 10));
    return { message: 'Todo deleted' };
  }
}
