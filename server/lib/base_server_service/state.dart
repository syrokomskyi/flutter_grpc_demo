import 'package:base_server/base_server.dart';
import 'package:share/share.dart';

class State extends BaseState {
  State({ServerState? state}) : state = state ?? ServerState();

  final ServerState state;

  State copyWith({
    ServerState? state,
  }) =>
      State(
        state: state ?? this.state,
      );

  @override
  List<Object?> get props => [...super.props, state];
}
