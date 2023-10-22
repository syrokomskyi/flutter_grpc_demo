import 'package:share/share.dart';

class TodoService extends TodoServiceBase {
  @override
  Future<Todo> getTodo(ServiceCall call, GetTodoByIdRequest request) async {
    final id = request.id;

    return Todo(id: id, title: 'Title $id', completed: false);
  }
}
