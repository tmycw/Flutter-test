import 'dart:typed_data';

import 'gbk_decoder_stub.dart'
    if (dart.library.io) 'gbk_decoder_io.dart'
    if (dart.library.js_interop) 'gbk_decoder_web.dart';

/// 平台无关的 GBK 解码入口。
/// - 移动端：charset_converter（调用系统 converter）
/// - Web 端：浏览器原生 TextDecoder('gbk')
/// - 其他：utf8 容错降级
Future<String> decodeGbk(Uint8List bytes) => decodeGbkPlatform(bytes);
