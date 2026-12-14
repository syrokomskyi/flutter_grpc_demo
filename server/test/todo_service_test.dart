import 'package:base_server/base_server.dart';
import 'package:server/direct_service/todo_service.dart' as direct;
import 'package:server/base_server_service/todo_service.dart' as base;
import 'package:share/share.dart';
import 'package:test/test.dart';

void main() {
  test('direct service returns a todo with the requested id', () async {
    final service = direct.TodoService();

    final todo = await service.getTodo(
      CallServiceMock(),
      GetTodoByIdRequest(id: 7),
    );

    expect(todo.id, 7);
    expect(todo.title, 'Title 7');
    expect(todo.completed, isFalse);
  });

  test('base service returns a todo with the requested id', () async {
    final service = base.TodoService();

    final todo = await service.getTodo(
      CallServiceMock(),
      GetTodoByIdRequest(id: 8),
    );

    expect(todo.id, 8);
    expect(todo.title, 'Title 8');
    expect(todo.completed, isFalse);
  });
}
