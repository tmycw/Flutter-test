import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'feature_item.freezed.dart';

/// 首页功能入口模型（不可变，freezed 自动生成 copyWith / 值相等）
@freezed
abstract class FeatureItem with _$FeatureItem {
  const factory FeatureItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) = _FeatureItem;
}
