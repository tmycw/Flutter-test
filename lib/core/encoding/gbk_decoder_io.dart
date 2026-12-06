import 'dart:typed_data';

import 'package:charset_converter/charset_converter.dart';

/// 移动端实现：通过平台通道调用系统 GBK 解码器。
Future<String> decodeGbkPlatform(Uint8List bytes) =>
    CharsetConverter.decode('GBK', bytes);
