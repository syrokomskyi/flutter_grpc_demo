import 'package:base_server/base_server.dart';

import 'live.dart';
import 'state.dart';
import 'todo_service.dart';

class Server extends BaseServer<Server, Live> {
  Server()
      : super(
          name: 'Demo',
          type: const ServerType(name: 'GRPC Demo', symbol: '🕸️'),
          live: Live(State()),
        );

  @override
  List<BaseService<BaseState>> get services => [TodoService()];
}
