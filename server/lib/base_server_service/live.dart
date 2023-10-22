import 'package:base_server/base_server.dart';
import 'package:share/share.dart';

import 'state.dart';

class Live extends BaseLive<State> {
  Live(super.state);

  Todo generateTask(int id) {
    final todo = Todo(id: id, title: 'Title $id', completed: false);

    // just emphasizing to state-able
    emit(state.copyWith());

    return todo;
  }
}

final live = Live(State());
