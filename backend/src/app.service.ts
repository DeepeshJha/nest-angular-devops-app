import { Injectable } from '@nestjs/common';

export interface Todo {
  id: number;
  title: string;
  completed: boolean;
}

@Injectable()
export class AppService {
  private todos: Todo[] = [
    { id: 1, title: 'Learn NestJS', completed: false },
    { id: 2, title: 'Learn Angular', completed: false },
    { id: 3, title: 'Setup Docker', completed: false },
  ];

  getAllTodos(): Todo[] {
    console.log('Fetching all todos');
    return this.todos;
  }

  getTodoById(id: number): Todo | undefined {
    return this.todos.find((todo) => todo.id === id);
  }

  createTodo(title: string): Todo {
    const newTodo: Todo = {
      id: Math.max(...this.todos.map((t) => t.id), 0) + 1,
      title,
      completed: false,
    };
    this.todos.push(newTodo);
    return newTodo;
  }

  updateTodo(id: number, updates: Partial<Todo>): Todo | undefined {
    const todo = this.todos.find((t) => t.id === id);
    if (todo) {
      Object.assign(todo, updates);
    }
    return todo;
  }

  deleteTodo(id: number): void {
    this.todos = this.todos.filter((t) => t.id !== id);
  }

  getHello(): string {
    return 'Hello from NestJS!';
  }
}
