import 'package:share/share.dart';

import 'live.dart';

class TodoService extends TodoServiceBase {
  @override
  Future<Todo> getTodo(ServiceCall call, GetTodoByIdRequest request) async =>
      live.generateTask(request.id);
}
