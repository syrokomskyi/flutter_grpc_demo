# gRPC demo server

Dart command-line server for the Flutter gRPC demo. The default mode uses the ecosystem `BaseServer` lifecycle; passing `direct` uses a plain `grpc.Server` instance.

## Run

```sh
dart pub get
dart run bin/server.dart
```

Direct mode:

```sh
dart run bin/server.dart direct
```

The default port is `8080`; set the `PORT` environment variable to override it.

## Test

```sh
dart test
```

Tests cover both service implementations and an in-process gRPC round trip through the `BaseServer` mode.
