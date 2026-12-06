import 'package:freezed_annotation/freezed_annotation.dart';

part 'watchlist_item.freezed.dart';

/// 自选股条目（可持久化：只存符号与顺序，不存行情）。
@freezed
abstract class WatchlistItem with _$WatchlistItem {
  const factory WatchlistItem({
    required String symbol,
    required String alias,
    required int sortOrder,
  }) = _WatchlistItem;
}
