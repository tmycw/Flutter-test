import 'package:flutter/material.dart';

/// SnackBar 的 BuildContext 扩展（消除各页面重复的 _showMessage 样板代码）
extension SnackbarExt on BuildContext {
  void showMessage(String message) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
