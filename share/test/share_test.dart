import 'package:share/share.dart';
import 'package:test/test.dart';

void main() {
  test('todo protobuf round trip preserves fields', () {
    final source = Todo(id: 42, title: 'Ship the demo', completed: true);

    final restored = Todo.fromBuffer(source.writeToBuffer());

    expect(restored.id, 42);
    expect(restored.title, 'Ship the demo');
    expect(restored.completed, isTrue);
  });

  test('todo request protobuf round trip preserves id', () {
    final source = GetTodoByIdRequest(id: 42);

    final restored = GetTodoByIdRequest.fromBuffer(source.writeToBuffer());

    expect(restored.id, 42);
  });

  test('server state protobuf round trip remains encodable', () {
    final restored = ServerState.fromBuffer(ServerState().writeToBuffer());

    expect(restored, isA<ServerState>());
  });
}
