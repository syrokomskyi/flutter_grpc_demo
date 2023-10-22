import 'package:base_server/base_server.dart';
import 'package:share/share.dart';

import 'todo_service.dart';

class Server extends BaseServer<Server> {
  Server()
      : super(
          name: 'Demo',
          type: const ServerType(name: 'GRPC', symbol: '🕸️'),
        );

  @override
  List<Service> get services => [TodoService()];
}
