# Shared contracts

Shared protobuf contracts and generated Dart types for the Flutter gRPC demo.

Run `generate_protobuf.bat` to regenerate the files in `lib/src/generated/` after changing files in `protos/`. Regeneration requires `protoc` and the Dart `protoc_plugin` executable on `PATH`.

This package is internal to the demo (`publish_to: none`). Unit tests verify the generated wire round trips:

```sh
dart pub get
dart test
```
