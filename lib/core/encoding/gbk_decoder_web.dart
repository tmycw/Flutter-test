import 'dart:js_interop';
import 'dart:typed_data';

@JS('TextDecoder')
extension type _TextDecoder._(JSObject _) implements JSObject {
  external factory _TextDecoder([String label]);
  external String decode(JSAny input);
}

/// Web 端实现：浏览器原生 TextDecoder('gbk')，无需平台通道。
Future<String> decodeGbkPlatform(Uint8List bytes) async {
  final decoder = _TextDecoder('gbk');
  return decoder.decode(bytes.toJS);
}
