import 'package:base_server/base_server.dart';
import 'package:share/share.dart';

import 'live.dart';
import 'todo_service.dart';

class Server extends BaseServer<Server, Live> {
  Server()
      : super(
          name: 'Demo',
          type: const ServerType(name: 'GRPC Demo', symbol: '🕸️'),
        );

  @override
  List<Service> get services => [TodoService()];
}
