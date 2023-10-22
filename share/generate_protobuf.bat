@echo Generating protobuf...

@setlocal

rmdir /S /Q "lib\src\generated"

Set "in=protos"
Set "out=lib\src\generated"

@mkdir "%out%"
protoc --dart_out=grpc:%out% -I%in% %in%\*

@echo You should add all new generated files to `lib\share.dart` manually. Sorry.

@endlocal
