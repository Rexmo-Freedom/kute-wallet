import 'dart:typed_data';

bool supported() => false;

Future<bool> write(Future<Uint8List?> png, String text) {
  // Nothing is written: the capture's failure is not this call's.
  png.ignore();
  return Future.value(false);
}
