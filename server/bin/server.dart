import 'dart:io' show Platform, stdout;

import 'package:server/base_server_service/server.dart' as bs_service;
import 'package:server/direct_service/todo_service.dart' as direct_service;
import 'package:share/share.dart' as share;

final port = int.parse(Platform.environment['PORT'] ?? '8080');

Future<void> main(List<String> arguments) async {
  if (arguments.isNotEmpty && arguments.first == 'direct') {
    await runWithDirectService();
  } else {
    await runWithBaseServerService();
  }
}

Future<share.Server> runWithDirectService({int? listenPort}) async {
  stdout.writeln('Starting server with direct service...');

  final server = share.Server.create(services: [
    direct_service.TodoService(),
  ]);
  await server.serve(port: listenPort ?? port);

  stdout.writeln('Server listening on port ${server.port}...');
  return server;
}

Future<bs_service.Server> runWithBaseServerService({int? listenPort}) async {
  stdout.writeln('Starting server with BaseServer service...');

  final server = bs_service.Server();
  await server.start(port: listenPort ?? port);

  stdout.writeln('Server listening on port ${server.port}...');
  return server;
}
