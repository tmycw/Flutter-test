import 'dart:convert';
import 'dart:typed_data';

/// 兜底实现（非 io / 非 web）：UTF-8 容错解码。
Future<String> decodeGbkPlatform(Uint8List bytes) async =>
    utf8.decode(bytes, allowMalformed: true);
