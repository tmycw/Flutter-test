// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_quote.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockQuote {
  String get symbol; // 规范键：sz000625 / sh600519
  String get code; // 000625
  String get name; // 长安汽车
  String get market; // sz / sh / hk
  double? get price;
  double? get previousClose;
  double? get open;
  double? get high;
  double? get low;
  double? get change;
  double? get changePercent;
  int? get volume; // 手
  double? get turnover; // 万元
  double? get turnoverRate; // %
  double? get peRatio;
  double? get marketCap; // 亿元
  DateTime get quotedAt; // 行情时间（可能来自上一交易日）
  bool get isTrading; // 是否处于交易时段
  bool get isSuspended;

  /// Create a copy of StockQuote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StockQuoteCopyWith<StockQuote> get copyWith =>
      _$StockQuoteCopyWithImpl<StockQuote>(this as StockQuote, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StockQuote &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.market, market) || other.market == market) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.previousClose, previousClose) ||
                other.previousClose == previousClose) &&
            (identical(other.open, open) || other.open == open) &&
            (identical(other.high, high) || other.high == high) &&
            (identical(other.low, low) || other.low == low) &&
            (identical(other.change, change) || other.change == change) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.turnover, turnover) ||
                other.turnover == turnover) &&
            (identical(other.turnoverRate, turnoverRate) ||
                other.turnoverRate == turnoverRate) &&
            (identical(other.peRatio, peRatio) || other.peRatio == peRatio) &&
            (identical(other.marketCap, marketCap) ||
                other.marketCap == marketCap) &&
            (identical(other.quotedAt, quotedAt) ||
                other.quotedAt == quotedAt) &&
            (identical(other.isTrading, isTrading) ||
                other.isTrading == isTrading) &&
            (identical(other.isSuspended, isSuspended) ||
                other.isSuspended == isSuspended));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        symbol,
        code,
        name,
        market,
        price,
        previousClose,
        open,
        high,
        low,
        change,
        changePercent,
        volume,
        turnover,
        turnoverRate,
        peRatio,
        marketCap,
        quotedAt,
        isTrading,
        isSuspended
      ]);

  @override
  String toString() {
    return 'StockQuote(symbol: $symbol, code: $code, name: $name, market: $market, price: $price, previousClose: $previousClose, open: $open, high: $high, low: $low, change: $change, changePercent: $changePercent, volume: $volume, turnover: $turnover, turnoverRate: $turnoverRate, peRatio: $peRatio, marketCap: $marketCap, quotedAt: $quotedAt, isTrading: $isTrading, isSuspended: $isSuspended)';
  }
}

/// @nodoc
abstract mixin class $StockQuoteCopyWith<$Res> {
  factory $StockQuoteCopyWith(
          StockQuote value, $Res Function(StockQuote) _then) =
      _$StockQuoteCopyWithImpl;
  @useResult
  $Res call(
      {String symbol,
      String code,
      String name,
      String market,
      double? price,
      double? previousClose,
      double? open,
      double? high,
      double? low,
      double? change,
      double? changePercent,
      int? volume,
      double? turnover,
      double? turnoverRate,
      double? peRatio,
      double? marketCap,
      DateTime quotedAt,
      bool isTrading,
      bool isSuspended});
}

/// @nodoc
class _$StockQuoteCopyWithImpl<$Res> implements $StockQuoteCopyWith<$Res> {
  _$StockQuoteCopyWithImpl(this._self, this._then);

  final StockQuote _self;
  final $Res Function(StockQuote) _then;

  /// Create a copy of StockQuote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symbol = null,
    Object? code = null,
    Object? name = null,
    Object? market = null,
    Object? price = freezed,
    Object? previousClose = freezed,
    Object? open = freezed,
    Object? high = freezed,
    Object? low = freezed,
    Object? change = freezed,
    Object? changePercent = freezed,
    Object? volume = freezed,
    Object? turnover = freezed,
    Object? turnoverRate = freezed,
    Object? peRatio = freezed,
    Object? marketCap = freezed,
    Object? quotedAt = null,
    Object? isTrading = null,
    Object? isSuspended = null,
  }) {
    return _then(_self.copyWith(
      symbol: null == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      market: null == market
          ? _self.market
          : market // ignore: cast_nullable_to_non_nullable
              as String,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      previousClose: freezed == previousClose
          ? _self.previousClose
          : previousClose // ignore: cast_nullable_to_non_nullable
              as double?,
      open: freezed == open
          ? _self.open
          : open // ignore: cast_nullable_to_non_nullable
              as double?,
      high: freezed == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double?,
      low: freezed == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double?,
      change: freezed == change
          ? _self.change
          : change // ignore: cast_nullable_to_non_nullable
              as double?,
      changePercent: freezed == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double?,
      volume: freezed == volume
          ? _self.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as int?,
      turnover: freezed == turnover
          ? _self.turnover
          : turnover // ignore: cast_nullable_to_non_nullable
              as double?,
      turnoverRate: freezed == turnoverRate
          ? _self.turnoverRate
          : turnoverRate // ignore: cast_nullable_to_non_nullable
              as double?,
      peRatio: freezed == peRatio
          ? _self.peRatio
          : peRatio // ignore: cast_nullable_to_non_nullable
              as double?,
      marketCap: freezed == marketCap
          ? _self.marketCap
          : marketCap // ignore: cast_nullable_to_non_nullable
              as double?,
      quotedAt: null == quotedAt
          ? _self.quotedAt
          : quotedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isTrading: null == isTrading
          ? _self.isTrading
          : isTrading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuspended: null == isSuspended
          ? _self.isSuspended
          : isSuspended // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [StockQuote].
extension StockQuotePatterns on StockQuote {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_StockQuote value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockQuote() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_StockQuote value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockQuote():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_StockQuote value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockQuote() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String symbol,
            String code,
            String name,
            String market,
            double? price,
            double? previousClose,
            double? open,
            double? high,
            double? low,
            double? change,
            double? changePercent,
            int? volume,
            double? turnover,
            double? turnoverRate,
            double? peRatio,
            double? marketCap,
            DateTime quotedAt,
            bool isTrading,
            bool isSuspended)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StockQuote() when $default != null:
        return $default(
            _that.symbol,
            _that.code,
            _that.name,
            _that.market,
            _that.price,
            _that.previousClose,
            _that.open,
            _that.high,
            _that.low,
            _that.change,
            _that.changePercent,
            _that.volume,
            _that.turnover,
            _that.turnoverRate,
            _that.peRatio,
            _that.marketCap,
            _that.quotedAt,
            _that.isTrading,
            _that.isSuspended);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String symbol,
            String code,
            String name,
            String market,
            double? price,
            double? previousClose,
            double? open,
            double? high,
            double? low,
            double? change,
            double? changePercent,
            int? volume,
            double? turnover,
            double? turnoverRate,
            double? peRatio,
            double? marketCap,
            DateTime quotedAt,
            bool isTrading,
            bool isSuspended)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockQuote():
        return $default(
            _that.symbol,
            _that.code,
            _that.name,
            _that.market,
            _that.price,
            _that.previousClose,
            _that.open,
            _that.high,
            _that.low,
            _that.change,
            _that.changePercent,
            _that.volume,
            _that.turnover,
            _that.turnoverRate,
            _that.peRatio,
            _that.marketCap,
            _that.quotedAt,
            _that.isTrading,
            _that.isSuspended);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String symbol,
            String code,
            String name,
            String market,
            double? price,
            double? previousClose,
            double? open,
            double? high,
            double? low,
            double? change,
            double? changePercent,
            int? volume,
            double? turnover,
            double? turnoverRate,
            double? peRatio,
            double? marketCap,
            DateTime quotedAt,
            bool isTrading,
            bool isSuspended)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StockQuote() when $default != null:
        return $default(
            _that.symbol,
            _that.code,
            _that.name,
            _that.market,
            _that.price,
            _that.previousClose,
            _that.open,
            _that.high,
            _that.low,
            _that.change,
            _that.changePercent,
            _that.volume,
            _that.turnover,
            _that.turnoverRate,
            _that.peRatio,
            _that.marketCap,
            _that.quotedAt,
            _that.isTrading,
            _that.isSuspended);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _StockQuote implements StockQuote {
  const _StockQuote(
      {required this.symbol,
      required this.code,
      required this.name,
      required this.market,
      this.price,
      this.previousClose,
      this.open,
      this.high,
      this.low,
      this.change,
      this.changePercent,
      this.volume,
      this.turnover,
      this.turnoverRate,
      this.peRatio,
      this.marketCap,
      required this.quotedAt,
      required this.isTrading,
      this.isSuspended = false});

  @override
  final String symbol;
// 规范键：sz000625 / sh600519
  @override
  final String code;
// 000625
  @override
  final String name;
// 长安汽车
  @override
  final String market;
// sz / sh / hk
  @override
  final double? price;
  @override
  final double? previousClose;
  @override
  final double? open;
  @override
  final double? high;
  @override
  final double? low;
  @override
  final double? change;
  @override
  final double? changePercent;
  @override
  final int? volume;
// 手
  @override
  final double? turnover;
// 万元
  @override
  final double? turnoverRate;
// %
  @override
  final double? peRatio;
  @override
  final double? marketCap;
// 亿元
  @override
  final DateTime quotedAt;
// 行情时间（可能来自上一交易日）
  @override
  final bool isTrading;
// 是否处于交易时段
  @override
  @JsonKey()
  final bool isSuspended;

  /// Create a copy of StockQuote
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StockQuoteCopyWith<_StockQuote> get copyWith =>
      __$StockQuoteCopyWithImpl<_StockQuote>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StockQuote &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.market, market) || other.market == market) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.previousClose, previousClose) ||
                other.previousClose == previousClose) &&
            (identical(other.open, open) || other.open == open) &&
            (identical(other.high, high) || other.high == high) &&
            (identical(other.low, low) || other.low == low) &&
            (identical(other.change, change) || other.change == change) &&
            (identical(other.changePercent, changePercent) ||
                other.changePercent == changePercent) &&
            (identical(other.volume, volume) || other.volume == volume) &&
            (identical(other.turnover, turnover) ||
                other.turnover == turnover) &&
            (identical(other.turnoverRate, turnoverRate) ||
                other.turnoverRate == turnoverRate) &&
            (identical(other.peRatio, peRatio) || other.peRatio == peRatio) &&
            (identical(other.marketCap, marketCap) ||
                other.marketCap == marketCap) &&
            (identical(other.quotedAt, quotedAt) ||
                other.quotedAt == quotedAt) &&
            (identical(other.isTrading, isTrading) ||
                other.isTrading == isTrading) &&
            (identical(other.isSuspended, isSuspended) ||
                other.isSuspended == isSuspended));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        symbol,
        code,
        name,
        market,
        price,
        previousClose,
        open,
        high,
        low,
        change,
        changePercent,
        volume,
        turnover,
        turnoverRate,
        peRatio,
        marketCap,
        quotedAt,
        isTrading,
        isSuspended
      ]);

  @override
  String toString() {
    return 'StockQuote(symbol: $symbol, code: $code, name: $name, market: $market, price: $price, previousClose: $previousClose, open: $open, high: $high, low: $low, change: $change, changePercent: $changePercent, volume: $volume, turnover: $turnover, turnoverRate: $turnoverRate, peRatio: $peRatio, marketCap: $marketCap, quotedAt: $quotedAt, isTrading: $isTrading, isSuspended: $isSuspended)';
  }
}

/// @nodoc
abstract mixin class _$StockQuoteCopyWith<$Res>
    implements $StockQuoteCopyWith<$Res> {
  factory _$StockQuoteCopyWith(
          _StockQuote value, $Res Function(_StockQuote) _then) =
      __$StockQuoteCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String symbol,
      String code,
      String name,
      String market,
      double? price,
      double? previousClose,
      double? open,
      double? high,
      double? low,
      double? change,
      double? changePercent,
      int? volume,
      double? turnover,
      double? turnoverRate,
      double? peRatio,
      double? marketCap,
      DateTime quotedAt,
      bool isTrading,
      bool isSuspended});
}

/// @nodoc
class __$StockQuoteCopyWithImpl<$Res> implements _$StockQuoteCopyWith<$Res> {
  __$StockQuoteCopyWithImpl(this._self, this._then);

  final _StockQuote _self;
  final $Res Function(_StockQuote) _then;

  /// Create a copy of StockQuote
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? symbol = null,
    Object? code = null,
    Object? name = null,
    Object? market = null,
    Object? price = freezed,
    Object? previousClose = freezed,
    Object? open = freezed,
    Object? high = freezed,
    Object? low = freezed,
    Object? change = freezed,
    Object? changePercent = freezed,
    Object? volume = freezed,
    Object? turnover = freezed,
    Object? turnoverRate = freezed,
    Object? peRatio = freezed,
    Object? marketCap = freezed,
    Object? quotedAt = null,
    Object? isTrading = null,
    Object? isSuspended = null,
  }) {
    return _then(_StockQuote(
      symbol: null == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      market: null == market
          ? _self.market
          : market // ignore: cast_nullable_to_non_nullable
              as String,
      price: freezed == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      previousClose: freezed == previousClose
          ? _self.previousClose
          : previousClose // ignore: cast_nullable_to_non_nullable
              as double?,
      open: freezed == open
          ? _self.open
          : open // ignore: cast_nullable_to_non_nullable
              as double?,
      high: freezed == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double?,
      low: freezed == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double?,
      change: freezed == change
          ? _self.change
          : change // ignore: cast_nullable_to_non_nullable
              as double?,
      changePercent: freezed == changePercent
          ? _self.changePercent
          : changePercent // ignore: cast_nullable_to_non_nullable
              as double?,
      volume: freezed == volume
          ? _self.volume
          : volume // ignore: cast_nullable_to_non_nullable
              as int?,
      turnover: freezed == turnover
          ? _self.turnover
          : turnover // ignore: cast_nullable_to_non_nullable
              as double?,
      turnoverRate: freezed == turnoverRate
          ? _self.turnoverRate
          : turnoverRate // ignore: cast_nullable_to_non_nullable
              as double?,
      peRatio: freezed == peRatio
          ? _self.peRatio
          : peRatio // ignore: cast_nullable_to_non_nullable
              as double?,
      marketCap: freezed == marketCap
          ? _self.marketCap
          : marketCap // ignore: cast_nullable_to_non_nullable
              as double?,
      quotedAt: null == quotedAt
          ? _self.quotedAt
          : quotedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isTrading: null == isTrading
          ? _self.isTrading
          : isTrading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuspended: null == isSuspended
          ? _self.isSuspended
          : isSuspended // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
