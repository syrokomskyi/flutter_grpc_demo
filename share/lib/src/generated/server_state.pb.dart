// This is a generated file - do not edit.
//
// Generated from server_state.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ServerState extends $pb.GeneratedMessage {
  factory ServerState() => ServerState._();

  ServerState._();

  factory ServerState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServerState()..mergeFromBuffer(data, registry);
  factory ServerState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServerState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServerState',
      createEmptyInstance: ServerState.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerState copyWith(void Function(ServerState) updates) =>
      super.copyWith((message) => updates(message as ServerState))
          as ServerState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ServerState() / ServerState.new instead')
  static ServerState create() => ServerState._();
  static $pb.GeneratedMessage $_createMessage() => ServerState._();
  @$core.override
  ServerState createEmptyInstance() => ServerState._();
  @$core.pragma('dart2js:noInline')
  static ServerState getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ServerState>(
          ServerState.$_createMessage);
  static ServerState? _defaultInstance;
}

const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
