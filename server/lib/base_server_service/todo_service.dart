import 'package:base_server/base_server.dart';
import 'package:share/share.dart';

import 'live.dart';

class TodoService extends TodoServiceBase
    with ServiceMock, ServerLive<Live>
    implements BaseService {
  @override
  Future<Todo> getTodo(ServiceCall call, GetTodoByIdRequest request) async =>
      live.generateTask(request.id);
}
