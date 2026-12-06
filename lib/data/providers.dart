import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'repositories/content_repository.dart';
import 'repositories/in_memory_content_repository.dart';

/// 依赖注入点：UI 层通过 ref.watch 获取仓库，不直接 new 具体实现。
/// 未来替换为网络实现只需改这一处 override。
final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return const InMemoryContentRepository();
});
