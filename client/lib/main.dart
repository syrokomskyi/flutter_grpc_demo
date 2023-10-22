import 'dart:math';

import 'package:dart_helpers/dart_helpers.dart';
import 'package:flutter/material.dart';
import 'package:share/share.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  late final ClientChannel channel;
  late final TodoServiceClient stub;

  Todo? todo;

  @override
  void initState() {
    super.initState();

    channel = ClientChannel(
      localHost,
      port: 8080,
      options: const ChannelOptions(
        credentials: ChannelCredentials.insecure(),
      ),
    );

    stub = TodoServiceClient(channel);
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
    final r = await stub.getTodo(GetTodoByIdRequest(id: id));
    setState(() {
      todo = r;
    });
  }
}
