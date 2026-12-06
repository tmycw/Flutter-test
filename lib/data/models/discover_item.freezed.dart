// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoverItem {
  String get title;
  String get description;
  String get tag;
  IconData get icon;
  Color get color;

  /// Create a copy of DiscoverItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscoverItemCopyWith<DiscoverItem> get copyWith =>
      _$DiscoverItemCopyWithImpl<DiscoverItem>(
          this as DiscoverItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscoverItem &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.tag, tag) || other.tag == tag) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, title, description, tag, icon, color);

  @override
  String toString() {
    return 'DiscoverItem(title: $title, description: $description, tag: $tag, icon: $icon, color: $color)';
  }
}

/// @nodoc
abstract mixin class $DiscoverItemCopyWith<$Res> {
  factory $DiscoverItemCopyWith(
          DiscoverItem value, $Res Function(DiscoverItem) _then) =
      _$DiscoverItemCopyWithImpl;
  @useResult
  $Res call(
      {String title,
      String description,
      String tag,
      IconData icon,
      Color color});
}

/// @nodoc
class _$DiscoverItemCopyWithImpl<$Res> implements $DiscoverItemCopyWith<$Res> {
  _$DiscoverItemCopyWithImpl(this._self, this._then);

  final DiscoverItem _self;
  final $Res Function(DiscoverItem) _then;

  /// Create a copy of DiscoverItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? tag = null,
    Object? icon = null,
    Object? color = null,
  }) {
    return _then(_self.copyWith(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      tag: null == tag
          ? _self.tag
          : tag // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as IconData,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as Color,
    ));
  }
}

/// Adds pattern-matching-related methods to [DiscoverItem].
extension DiscoverItemPatterns on DiscoverItem {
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
    TResult Function(_DiscoverItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverItem() when $default != null:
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
    TResult Function(_DiscoverItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverItem():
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
    TResult? Function(_DiscoverItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverItem() when $default != null:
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
    TResult Function(String title, String description, String tag,
            IconData icon, Color color)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverItem() when $default != null:
        return $default(
            _that.title, _that.description, _that.tag, _that.icon, _that.color);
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
    TResult Function(String title, String description, String tag,
            IconData icon, Color color)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverItem():
        return $default(
            _that.title, _that.description, _that.tag, _that.icon, _that.color);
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
    TResult? Function(String title, String description, String tag,
            IconData icon, Color color)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverItem() when $default != null:
        return $default(
            _that.title, _that.description, _that.tag, _that.icon, _that.color);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DiscoverItem implements DiscoverItem {
  const _DiscoverItem(
      {required this.title,
      required this.description,
      required this.tag,
      required this.icon,
      required this.color});

  @override
  final String title;
  @override
  final String description;
  @override
  final String tag;
  @override
  final IconData icon;
  @override
  final Color color;

  /// Create a copy of DiscoverItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DiscoverItemCopyWith<_DiscoverItem> get copyWith =>
      __$DiscoverItemCopyWithImpl<_DiscoverItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DiscoverItem &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.tag, tag) || other.tag == tag) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, title, description, tag, icon, color);

  @override
  String toString() {
    return 'DiscoverItem(title: $title, description: $description, tag: $tag, icon: $icon, color: $color)';
  }
}

/// @nodoc
abstract mixin class _$DiscoverItemCopyWith<$Res>
    implements $DiscoverItemCopyWith<$Res> {
  factory _$DiscoverItemCopyWith(
          _DiscoverItem value, $Res Function(_DiscoverItem) _then) =
      __$DiscoverItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String title,
      String description,
      String tag,
      IconData icon,
      Color color});
}

/// @nodoc
class __$DiscoverItemCopyWithImpl<$Res>
    implements _$DiscoverItemCopyWith<$Res> {
  __$DiscoverItemCopyWithImpl(this._self, this._then);

  final _DiscoverItem _self;
  final $Res Function(_DiscoverItem) _then;

  /// Create a copy of DiscoverItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? tag = null,
    Object? icon = null,
    Object? color = null,
  }) {
    return _then(_DiscoverItem(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      tag: null == tag
          ? _self.tag
          : tag // ignore: cast_nullable_to_non_nullable
              as String,
      icon: null == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as IconData,
      color: null == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as Color,
    ));
  }
}

// dart format on
