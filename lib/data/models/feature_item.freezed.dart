// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feature_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeatureItem {
  String get title;
  String get subtitle;
  IconData get icon;
  Color get color;

  /// Create a copy of FeatureItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FeatureItemCopyWith<FeatureItem> get copyWith =>
      _$FeatureItemCopyWithImpl<FeatureItem>(this as FeatureItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeatureItem &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title, subtitle, icon, color);

  @override
  String toString() {
    return 'FeatureItem(title: $title, subtitle: $subtitle, icon: $icon, color: $color)';
  }
}

/// @nodoc
abstract mixin class $FeatureItemCopyWith<$Res> {
  factory $FeatureItemCopyWith(
          FeatureItem value, $Res Function(FeatureItem) _then) =
      _$FeatureItemCopyWithImpl;
  @useResult
  $Res call({String title, String subtitle, IconData icon, Color color});
}

/// @nodoc
class _$FeatureItemCopyWithImpl<$Res> implements $FeatureItemCopyWith<$Res> {
  _$FeatureItemCopyWithImpl(this._self, this._then);

  final FeatureItem _self;
  final $Res Function(FeatureItem) _then;

  /// Create a copy of FeatureItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? subtitle = null,
    Object? icon = null,
    Object? color = null,
  }) {
    return _then(_self.copyWith(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _self.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [FeatureItem].
extension FeatureItemPatterns on FeatureItem {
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
    TResult Function(_FeatureItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FeatureItem() when $default != null:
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
    TResult Function(_FeatureItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeatureItem():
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
    TResult? Function(_FeatureItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeatureItem() when $default != null:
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
    TResult Function(String title, String subtitle, IconData icon, Color color)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FeatureItem() when $default != null:
        return $default(_that.title, _that.subtitle, _that.icon, _that.color);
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
    TResult Function(String title, String subtitle, IconData icon, Color color)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeatureItem():
        return $default(_that.title, _that.subtitle, _that.icon, _that.color);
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
            String title, String subtitle, IconData icon, Color color)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeatureItem() when $default != null:
        return $default(_that.title, _that.subtitle, _that.icon, _that.color);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _FeatureItem implements FeatureItem {
  const _FeatureItem(
      {required this.title,
      required this.subtitle,
      required this.icon,
      required this.color});

  @override
  final String title;
  @override
  final String subtitle;
  @override
  final IconData icon;
  @override
  final Color color;

  /// Create a copy of FeatureItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FeatureItemCopyWith<_FeatureItem> get copyWith =>
      __$FeatureItemCopyWithImpl<_FeatureItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FeatureItem &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color));
  }

  @override
  int get hashCode => Object.hash(runtimeType, title, subtitle, icon, color);

  @override
  String toString() {
    return 'FeatureItem(title: $title, subtitle: $subtitle, icon: $icon, color: $color)';
  }
}

/// @nodoc
abstract mixin class _$FeatureItemCopyWith<$Res>
    implements $FeatureItemCopyWith<$Res> {
  factory _$FeatureItemCopyWith(
          _FeatureItem value, $Res Function(_FeatureItem) _then) =
      __$FeatureItemCopyWithImpl;
  @override
  @useResult
  $Res call({String title, String subtitle, IconData icon, Color color});
}

/// @nodoc
class __$FeatureItemCopyWithImpl<$Res> implements _$FeatureItemCopyWith<$Res> {
  __$FeatureItemCopyWithImpl(this._self, this._then);

  final _FeatureItem _self;
  final $Res Function(_FeatureItem) _then;

  /// Create a copy of FeatureItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? title = null,
    Object? subtitle = null,
    Object? icon = null,
    Object? color = null,
  }) {
    return _then(_FeatureItem(
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _self.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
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
