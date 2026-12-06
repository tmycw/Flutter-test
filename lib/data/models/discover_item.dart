import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discover_item.freezed.dart';

/// 发现页卡片模型（不可变）
@freezed
abstract class DiscoverItem with _$DiscoverItem {
  const factory DiscoverItem({
    required String title,
    required String description,
    required String tag,
    required IconData icon,
    required Color color,
  }) = _DiscoverItem;
}
