# Flutter gRPC demo client

Flutter client for the full-stack Dart gRPC demo.

Start the server first (`server/README.md`), then run:

```sh
flutter pub get
flutter run
```

The client connects to port `8080`. Android emulators use `10.0.2.2` to reach the host machine; other platforms use `localhost`.

Widget tests cover the initial state, a successful response, RPC failure presentation, and disposal:

```sh
flutter test
```
