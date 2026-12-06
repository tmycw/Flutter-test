import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_item.freezed.dart';

/// 最近活动模型（不可变）
@freezed
abstract class ActivityItem with _$ActivityItem {
  const factory ActivityItem({
    required String title,
    required String time,
    required IconData icon,
    required Color color,
  }) = _ActivityItem;
}
