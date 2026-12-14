# Flutter gRPC Demo

A small full-stack Dart demo: one Flutter client and one Dart gRPC server sharing generated protobuf contracts.

Original walkthrough: <https://www.youtube.com/live/jCbclWBV32o>

## Architecture

| Component | Role |
| --- | --- |
| `share/` | Internal non-publishable package with `.proto` contracts and generated Dart types/client/server stubs. |
| `server/` | Dart command-line gRPC server. It exposes the same service through a default `BaseServer` integration and an optional direct `grpc.Server` mode. |
| `client/` | Flutter application that requests a todo over insecure local gRPC. On Android it uses the emulator host alias `10.0.2.2`; elsewhere it uses `localhost`. |

## Prerequisites

- Flutter/Dart SDK versions satisfying the component `pubspec.yaml` constraints.
- For protobuf regeneration only: `protoc` and the Dart `protoc_plugin` executable available on `PATH`.

Install dependencies from the repository root:

```sh
cd share && dart pub get
cd ../server && dart pub get
cd ../client && flutter pub get
```

## Run

Start the server in the default `BaseServer` mode:

```sh
cd server
dart run bin/server.dart
```

Or start the direct `grpc.Server` mode:

```sh
cd server
dart run bin/server.dart direct
```

The default port is `8080`. Set `PORT` to use another port.

Run the Flutter client in another terminal:

```sh
cd client
flutter run
```

Press the floating action button to request a todo. RPC failures are shown in the UI as an unavailable service instead of becoming unhandled asynchronous errors.

## Regenerate protobuf code

From the repository root on Windows:

```bat
generate_all.bat
```

Or from `share/`:

```bat
generate_protobuf.bat
```

Generated files are written to `share/lib/src/generated/` and are intentionally tracked so consumers do not need `protoc` for normal development.

## Verify

```sh
cd share && dart format --output=none --set-exit-if-changed . && dart analyze --fatal-infos --fatal-warnings && dart test
cd ../server && dart format --output=none --set-exit-if-changed . && dart analyze --fatal-infos --fatal-warnings && dart test
cd ../client && dart format --output=none --set-exit-if-changed . && flutter analyze --fatal-infos --fatal-warnings && flutter test
```

The server tests include an in-process gRPC round trip; no external server process is needed.

## Thanks

Craig & Gianfranco Papa
