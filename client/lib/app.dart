import 'dart:async';
import 'dart:math';

import 'package:dart_helpers/dart_helpers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share/share.dart';

/// Fetches one todo for a request.
typedef TodoFetcher = Future<Todo> Function(GetTodoByIdRequest request);

class App extends StatefulWidget {
  const App({
    super.key,
    this.fetchTodo,
  });

  /// Optional RPC seam used by tests. Production creates the gRPC stub.
  final TodoFetcher? fetchTodo;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  ClientChannel? channel;
  late final TodoFetcher fetchTodo;

  Todo? todo;
  var hasError = false;

  @override
  void initState() {
    super.initState();

    final injectedFetchTodo = widget.fetchTodo;
    if (injectedFetchTodo != null) {
      fetchTodo = injectedFetchTodo;
      return;
    }

    final productionChannel = ClientChannel(
      localHost,
      port: 8080,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
      ),
    );
    channel = productionChannel;

    final stub = TodoServiceClient(productionChannel);
    fetchTodo = (request) => stub.getTodo(request);
  }

  @override
  void dispose() {
    final productionChannel = channel;
    if (productionChannel != null) {
      unawaited(productionChannel.shutdown());
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (todo != null)
                Text('#${todo!.id} `${todo!.title}` ${todo!.completed}')
              else if (hasError)
                const Text('Todo service is unavailable.')
              else
                const Text('Get your Todo!'),
              FloatingActionButton(
                onPressed: getTodo,
                child: const Icon(Icons.get_app),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void getTodo() async {
    final id = Random().nextInt(100);
    try {
      final r = await fetchTodo(GetTodoByIdRequest(id: id));
      if (!mounted) {
        return;
      }

      setState(() {
        todo = r;
        hasError = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        todo = null;
        hasError = true;
      });
    }
  }
}
