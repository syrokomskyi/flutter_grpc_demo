import 'package:server/base_server_service/server.dart' as demo_server;
import 'package:share/share.dart';
import 'package:test/test.dart';

void main() {
  test('BaseServer mode serves a todo over in-process grpc', () async {
    final server = demo_server.Server();
    await server.start();

    final channel = ClientChannel(
      '127.0.0.1',
      port: server.port,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
      ),
    );

    try {
      final todo = await TodoServiceClient(channel).getTodo(
        GetTodoByIdRequest(id: 9),
      );

      expect(todo.id, 9);
      expect(todo.title, 'Title 9');
      expect(todo.completed, isFalse);
    } finally {
      await channel.shutdown();
      await server.shutdown();
    }
  });
}
