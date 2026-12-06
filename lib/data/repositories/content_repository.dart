import '../models/activity_item.dart';
import '../models/discover_item.dart';
import '../models/feature_item.dart';

/// 内容仓库抽象（依赖倒置：UI 层依赖抽象而非具体实现）
///
/// 这样未来替换为网络 API / 数据库实现时，UI 层无需改动。
abstract interface class ContentRepository {
  List<FeatureItem> getFeatures();
  List<DiscoverItem> getDiscoverItems();
  List<ActivityItem> getActivities();
  List<String> getDiscoverCategories();
}
