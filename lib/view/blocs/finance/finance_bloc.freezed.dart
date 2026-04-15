// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FinanceEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime? date) onDateChange,
    required TResult Function(DateTime? time) onTimeChange,
    required TResult Function(String? source) onSourceChange,
    required TResult Function(String? category) onCategoryChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(
      int? price,
      String? subCategory,
      String? subSource,
    )
    onFinanceChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime? date)? onDateChange,
    TResult? Function(DateTime? time)? onTimeChange,
    TResult? Function(String? source)? onSourceChange,
    TResult? Function(String? category)? onCategoryChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime? date)? onDateChange,
    TResult Function(DateTime? time)? onTimeChange,
    TResult Function(String? source)? onSourceChange,
    TResult Function(String? category)? onCategoryChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnDateChange value) onDateChange,
    required TResult Function(_OnTimeChange value) onTimeChange,
    required TResult Function(_OnSourceChange value) onSourceChange,
    required TResult Function(_OnCategoryChange value) onCategoryChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnFinanceChange value) onFinanceChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnDateChange value)? onDateChange,
    TResult? Function(_OnTimeChange value)? onTimeChange,
    TResult? Function(_OnSourceChange value)? onSourceChange,
    TResult? Function(_OnCategoryChange value)? onCategoryChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnFinanceChange value)? onFinanceChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnDateChange value)? onDateChange,
    TResult Function(_OnTimeChange value)? onTimeChange,
    TResult Function(_OnSourceChange value)? onSourceChange,
    TResult Function(_OnCategoryChange value)? onCategoryChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnFinanceChange value)? onFinanceChange,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanceEventCopyWith<$Res> {
  factory $FinanceEventCopyWith(
    FinanceEvent value,
    $Res Function(FinanceEvent) then,
  ) = _$FinanceEventCopyWithImpl<$Res, FinanceEvent>;
}

/// @nodoc
class _$FinanceEventCopyWithImpl<$Res, $Val extends FinanceEvent>
    implements $FinanceEventCopyWith<$Res> {
  _$FinanceEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$OnDateChangeImplCopyWith<$Res> {
  factory _$$OnDateChangeImplCopyWith(
    _$OnDateChangeImpl value,
    $Res Function(_$OnDateChangeImpl) then,
  ) = __$$OnDateChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DateTime? date});
}

/// @nodoc
class __$$OnDateChangeImplCopyWithImpl<$Res>
    extends _$FinanceEventCopyWithImpl<$Res, _$OnDateChangeImpl>
    implements _$$OnDateChangeImplCopyWith<$Res> {
  __$$OnDateChangeImplCopyWithImpl(
    _$OnDateChangeImpl _value,
    $Res Function(_$OnDateChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = freezed}) {
    return _then(
      _$OnDateChangeImpl(
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

class _$OnDateChangeImpl implements _OnDateChange {
  const _$OnDateChangeImpl({this.date});

  @override
  final DateTime? date;

  @override
  String toString() {
    return 'FinanceEvent.onDateChange(date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnDateChangeImpl &&
            (identical(other.date, date) || other.date == date));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnDateChangeImplCopyWith<_$OnDateChangeImpl> get copyWith =>
      __$$OnDateChangeImplCopyWithImpl<_$OnDateChangeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime? date) onDateChange,
    required TResult Function(DateTime? time) onTimeChange,
    required TResult Function(String? source) onSourceChange,
    required TResult Function(String? category) onCategoryChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(
      int? price,
      String? subCategory,
      String? subSource,
    )
    onFinanceChange,
  }) {
    return onDateChange(date);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime? date)? onDateChange,
    TResult? Function(DateTime? time)? onTimeChange,
    TResult? Function(String? source)? onSourceChange,
    TResult? Function(String? category)? onCategoryChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
  }) {
    return onDateChange?.call(date);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime? date)? onDateChange,
    TResult Function(DateTime? time)? onTimeChange,
    TResult Function(String? source)? onSourceChange,
    TResult Function(String? category)? onCategoryChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
    required TResult orElse(),
  }) {
    if (onDateChange != null) {
      return onDateChange(date);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnDateChange value) onDateChange,
    required TResult Function(_OnTimeChange value) onTimeChange,
    required TResult Function(_OnSourceChange value) onSourceChange,
    required TResult Function(_OnCategoryChange value) onCategoryChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnFinanceChange value) onFinanceChange,
  }) {
    return onDateChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnDateChange value)? onDateChange,
    TResult? Function(_OnTimeChange value)? onTimeChange,
    TResult? Function(_OnSourceChange value)? onSourceChange,
    TResult? Function(_OnCategoryChange value)? onCategoryChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnFinanceChange value)? onFinanceChange,
  }) {
    return onDateChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnDateChange value)? onDateChange,
    TResult Function(_OnTimeChange value)? onTimeChange,
    TResult Function(_OnSourceChange value)? onSourceChange,
    TResult Function(_OnCategoryChange value)? onCategoryChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnFinanceChange value)? onFinanceChange,
    required TResult orElse(),
  }) {
    if (onDateChange != null) {
      return onDateChange(this);
    }
    return orElse();
  }
}

abstract class _OnDateChange implements FinanceEvent {
  const factory _OnDateChange({final DateTime? date}) = _$OnDateChangeImpl;

  DateTime? get date;

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnDateChangeImplCopyWith<_$OnDateChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnTimeChangeImplCopyWith<$Res> {
  factory _$$OnTimeChangeImplCopyWith(
    _$OnTimeChangeImpl value,
    $Res Function(_$OnTimeChangeImpl) then,
  ) = __$$OnTimeChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DateTime? time});
}

/// @nodoc
class __$$OnTimeChangeImplCopyWithImpl<$Res>
    extends _$FinanceEventCopyWithImpl<$Res, _$OnTimeChangeImpl>
    implements _$$OnTimeChangeImplCopyWith<$Res> {
  __$$OnTimeChangeImplCopyWithImpl(
    _$OnTimeChangeImpl _value,
    $Res Function(_$OnTimeChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? time = freezed}) {
    return _then(
      _$OnTimeChangeImpl(
        time: freezed == time
            ? _value.time
            : time // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

class _$OnTimeChangeImpl implements _OnTimeChange {
  const _$OnTimeChangeImpl({this.time});

  @override
  final DateTime? time;

  @override
  String toString() {
    return 'FinanceEvent.onTimeChange(time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnTimeChangeImpl &&
            (identical(other.time, time) || other.time == time));
  }

  @override
  int get hashCode => Object.hash(runtimeType, time);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnTimeChangeImplCopyWith<_$OnTimeChangeImpl> get copyWith =>
      __$$OnTimeChangeImplCopyWithImpl<_$OnTimeChangeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime? date) onDateChange,
    required TResult Function(DateTime? time) onTimeChange,
    required TResult Function(String? source) onSourceChange,
    required TResult Function(String? category) onCategoryChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(
      int? price,
      String? subCategory,
      String? subSource,
    )
    onFinanceChange,
  }) {
    return onTimeChange(time);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime? date)? onDateChange,
    TResult? Function(DateTime? time)? onTimeChange,
    TResult? Function(String? source)? onSourceChange,
    TResult? Function(String? category)? onCategoryChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
  }) {
    return onTimeChange?.call(time);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime? date)? onDateChange,
    TResult Function(DateTime? time)? onTimeChange,
    TResult Function(String? source)? onSourceChange,
    TResult Function(String? category)? onCategoryChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
    required TResult orElse(),
  }) {
    if (onTimeChange != null) {
      return onTimeChange(time);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnDateChange value) onDateChange,
    required TResult Function(_OnTimeChange value) onTimeChange,
    required TResult Function(_OnSourceChange value) onSourceChange,
    required TResult Function(_OnCategoryChange value) onCategoryChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnFinanceChange value) onFinanceChange,
  }) {
    return onTimeChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnDateChange value)? onDateChange,
    TResult? Function(_OnTimeChange value)? onTimeChange,
    TResult? Function(_OnSourceChange value)? onSourceChange,
    TResult? Function(_OnCategoryChange value)? onCategoryChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnFinanceChange value)? onFinanceChange,
  }) {
    return onTimeChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnDateChange value)? onDateChange,
    TResult Function(_OnTimeChange value)? onTimeChange,
    TResult Function(_OnSourceChange value)? onSourceChange,
    TResult Function(_OnCategoryChange value)? onCategoryChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnFinanceChange value)? onFinanceChange,
    required TResult orElse(),
  }) {
    if (onTimeChange != null) {
      return onTimeChange(this);
    }
    return orElse();
  }
}

abstract class _OnTimeChange implements FinanceEvent {
  const factory _OnTimeChange({final DateTime? time}) = _$OnTimeChangeImpl;

  DateTime? get time;

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnTimeChangeImplCopyWith<_$OnTimeChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSourceChangeImplCopyWith<$Res> {
  factory _$$OnSourceChangeImplCopyWith(
    _$OnSourceChangeImpl value,
    $Res Function(_$OnSourceChangeImpl) then,
  ) = __$$OnSourceChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? source});
}

/// @nodoc
class __$$OnSourceChangeImplCopyWithImpl<$Res>
    extends _$FinanceEventCopyWithImpl<$Res, _$OnSourceChangeImpl>
    implements _$$OnSourceChangeImplCopyWith<$Res> {
  __$$OnSourceChangeImplCopyWithImpl(
    _$OnSourceChangeImpl _value,
    $Res Function(_$OnSourceChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? source = freezed}) {
    return _then(
      _$OnSourceChangeImpl(
        source: freezed == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnSourceChangeImpl implements _OnSourceChange {
  const _$OnSourceChangeImpl({this.source});

  @override
  final String? source;

  @override
  String toString() {
    return 'FinanceEvent.onSourceChange(source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSourceChangeImpl &&
            (identical(other.source, source) || other.source == source));
  }

  @override
  int get hashCode => Object.hash(runtimeType, source);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSourceChangeImplCopyWith<_$OnSourceChangeImpl> get copyWith =>
      __$$OnSourceChangeImplCopyWithImpl<_$OnSourceChangeImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime? date) onDateChange,
    required TResult Function(DateTime? time) onTimeChange,
    required TResult Function(String? source) onSourceChange,
    required TResult Function(String? category) onCategoryChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(
      int? price,
      String? subCategory,
      String? subSource,
    )
    onFinanceChange,
  }) {
    return onSourceChange(source);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime? date)? onDateChange,
    TResult? Function(DateTime? time)? onTimeChange,
    TResult? Function(String? source)? onSourceChange,
    TResult? Function(String? category)? onCategoryChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
  }) {
    return onSourceChange?.call(source);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime? date)? onDateChange,
    TResult Function(DateTime? time)? onTimeChange,
    TResult Function(String? source)? onSourceChange,
    TResult Function(String? category)? onCategoryChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
    required TResult orElse(),
  }) {
    if (onSourceChange != null) {
      return onSourceChange(source);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnDateChange value) onDateChange,
    required TResult Function(_OnTimeChange value) onTimeChange,
    required TResult Function(_OnSourceChange value) onSourceChange,
    required TResult Function(_OnCategoryChange value) onCategoryChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnFinanceChange value) onFinanceChange,
  }) {
    return onSourceChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnDateChange value)? onDateChange,
    TResult? Function(_OnTimeChange value)? onTimeChange,
    TResult? Function(_OnSourceChange value)? onSourceChange,
    TResult? Function(_OnCategoryChange value)? onCategoryChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnFinanceChange value)? onFinanceChange,
  }) {
    return onSourceChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnDateChange value)? onDateChange,
    TResult Function(_OnTimeChange value)? onTimeChange,
    TResult Function(_OnSourceChange value)? onSourceChange,
    TResult Function(_OnCategoryChange value)? onCategoryChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnFinanceChange value)? onFinanceChange,
    required TResult orElse(),
  }) {
    if (onSourceChange != null) {
      return onSourceChange(this);
    }
    return orElse();
  }
}

abstract class _OnSourceChange implements FinanceEvent {
  const factory _OnSourceChange({final String? source}) = _$OnSourceChangeImpl;

  String? get source;

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSourceChangeImplCopyWith<_$OnSourceChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnCategoryChangeImplCopyWith<$Res> {
  factory _$$OnCategoryChangeImplCopyWith(
    _$OnCategoryChangeImpl value,
    $Res Function(_$OnCategoryChangeImpl) then,
  ) = __$$OnCategoryChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? category});
}

/// @nodoc
class __$$OnCategoryChangeImplCopyWithImpl<$Res>
    extends _$FinanceEventCopyWithImpl<$Res, _$OnCategoryChangeImpl>
    implements _$$OnCategoryChangeImplCopyWith<$Res> {
  __$$OnCategoryChangeImplCopyWithImpl(
    _$OnCategoryChangeImpl _value,
    $Res Function(_$OnCategoryChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? category = freezed}) {
    return _then(
      _$OnCategoryChangeImpl(
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnCategoryChangeImpl implements _OnCategoryChange {
  const _$OnCategoryChangeImpl({this.category});

  @override
  final String? category;

  @override
  String toString() {
    return 'FinanceEvent.onCategoryChange(category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnCategoryChangeImpl &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnCategoryChangeImplCopyWith<_$OnCategoryChangeImpl> get copyWith =>
      __$$OnCategoryChangeImplCopyWithImpl<_$OnCategoryChangeImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime? date) onDateChange,
    required TResult Function(DateTime? time) onTimeChange,
    required TResult Function(String? source) onSourceChange,
    required TResult Function(String? category) onCategoryChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(
      int? price,
      String? subCategory,
      String? subSource,
    )
    onFinanceChange,
  }) {
    return onCategoryChange(category);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime? date)? onDateChange,
    TResult? Function(DateTime? time)? onTimeChange,
    TResult? Function(String? source)? onSourceChange,
    TResult? Function(String? category)? onCategoryChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
  }) {
    return onCategoryChange?.call(category);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime? date)? onDateChange,
    TResult Function(DateTime? time)? onTimeChange,
    TResult Function(String? source)? onSourceChange,
    TResult Function(String? category)? onCategoryChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
    required TResult orElse(),
  }) {
    if (onCategoryChange != null) {
      return onCategoryChange(category);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnDateChange value) onDateChange,
    required TResult Function(_OnTimeChange value) onTimeChange,
    required TResult Function(_OnSourceChange value) onSourceChange,
    required TResult Function(_OnCategoryChange value) onCategoryChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnFinanceChange value) onFinanceChange,
  }) {
    return onCategoryChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnDateChange value)? onDateChange,
    TResult? Function(_OnTimeChange value)? onTimeChange,
    TResult? Function(_OnSourceChange value)? onSourceChange,
    TResult? Function(_OnCategoryChange value)? onCategoryChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnFinanceChange value)? onFinanceChange,
  }) {
    return onCategoryChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnDateChange value)? onDateChange,
    TResult Function(_OnTimeChange value)? onTimeChange,
    TResult Function(_OnSourceChange value)? onSourceChange,
    TResult Function(_OnCategoryChange value)? onCategoryChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnFinanceChange value)? onFinanceChange,
    required TResult orElse(),
  }) {
    if (onCategoryChange != null) {
      return onCategoryChange(this);
    }
    return orElse();
  }
}

abstract class _OnCategoryChange implements FinanceEvent {
  const factory _OnCategoryChange({final String? category}) =
      _$OnCategoryChangeImpl;

  String? get category;

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnCategoryChangeImplCopyWith<_$OnCategoryChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSelectedDateChangeImplCopyWith<$Res> {
  factory _$$OnSelectedDateChangeImplCopyWith(
    _$OnSelectedDateChangeImpl value,
    $Res Function(_$OnSelectedDateChangeImpl) then,
  ) = __$$OnSelectedDateChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PickerDateRange? selectedDate});
}

/// @nodoc
class __$$OnSelectedDateChangeImplCopyWithImpl<$Res>
    extends _$FinanceEventCopyWithImpl<$Res, _$OnSelectedDateChangeImpl>
    implements _$$OnSelectedDateChangeImplCopyWith<$Res> {
  __$$OnSelectedDateChangeImplCopyWithImpl(
    _$OnSelectedDateChangeImpl _value,
    $Res Function(_$OnSelectedDateChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? selectedDate = freezed}) {
    return _then(
      _$OnSelectedDateChangeImpl(
        selectedDate: freezed == selectedDate
            ? _value.selectedDate
            : selectedDate // ignore: cast_nullable_to_non_nullable
                  as PickerDateRange?,
      ),
    );
  }
}

/// @nodoc

class _$OnSelectedDateChangeImpl implements _OnSelectedDateChange {
  const _$OnSelectedDateChangeImpl({this.selectedDate});

  @override
  final PickerDateRange? selectedDate;

  @override
  String toString() {
    return 'FinanceEvent.onSelectedDateChange(selectedDate: $selectedDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSelectedDateChangeImpl &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedDate);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSelectedDateChangeImplCopyWith<_$OnSelectedDateChangeImpl>
  get copyWith =>
      __$$OnSelectedDateChangeImplCopyWithImpl<_$OnSelectedDateChangeImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime? date) onDateChange,
    required TResult Function(DateTime? time) onTimeChange,
    required TResult Function(String? source) onSourceChange,
    required TResult Function(String? category) onCategoryChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(
      int? price,
      String? subCategory,
      String? subSource,
    )
    onFinanceChange,
  }) {
    return onSelectedDateChange(selectedDate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime? date)? onDateChange,
    TResult? Function(DateTime? time)? onTimeChange,
    TResult? Function(String? source)? onSourceChange,
    TResult? Function(String? category)? onCategoryChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
  }) {
    return onSelectedDateChange?.call(selectedDate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime? date)? onDateChange,
    TResult Function(DateTime? time)? onTimeChange,
    TResult Function(String? source)? onSourceChange,
    TResult Function(String? category)? onCategoryChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
    required TResult orElse(),
  }) {
    if (onSelectedDateChange != null) {
      return onSelectedDateChange(selectedDate);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnDateChange value) onDateChange,
    required TResult Function(_OnTimeChange value) onTimeChange,
    required TResult Function(_OnSourceChange value) onSourceChange,
    required TResult Function(_OnCategoryChange value) onCategoryChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnFinanceChange value) onFinanceChange,
  }) {
    return onSelectedDateChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnDateChange value)? onDateChange,
    TResult? Function(_OnTimeChange value)? onTimeChange,
    TResult? Function(_OnSourceChange value)? onSourceChange,
    TResult? Function(_OnCategoryChange value)? onCategoryChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnFinanceChange value)? onFinanceChange,
  }) {
    return onSelectedDateChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnDateChange value)? onDateChange,
    TResult Function(_OnTimeChange value)? onTimeChange,
    TResult Function(_OnSourceChange value)? onSourceChange,
    TResult Function(_OnCategoryChange value)? onCategoryChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnFinanceChange value)? onFinanceChange,
    required TResult orElse(),
  }) {
    if (onSelectedDateChange != null) {
      return onSelectedDateChange(this);
    }
    return orElse();
  }
}

abstract class _OnSelectedDateChange implements FinanceEvent {
  const factory _OnSelectedDateChange({final PickerDateRange? selectedDate}) =
      _$OnSelectedDateChangeImpl;

  PickerDateRange? get selectedDate;

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSelectedDateChangeImplCopyWith<_$OnSelectedDateChangeImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnFinanceChangeImplCopyWith<$Res> {
  factory _$$OnFinanceChangeImplCopyWith(
    _$OnFinanceChangeImpl value,
    $Res Function(_$OnFinanceChangeImpl) then,
  ) = __$$OnFinanceChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? price, String? subCategory, String? subSource});
}

/// @nodoc
class __$$OnFinanceChangeImplCopyWithImpl<$Res>
    extends _$FinanceEventCopyWithImpl<$Res, _$OnFinanceChangeImpl>
    implements _$$OnFinanceChangeImplCopyWith<$Res> {
  __$$OnFinanceChangeImplCopyWithImpl(
    _$OnFinanceChangeImpl _value,
    $Res Function(_$OnFinanceChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? price = freezed,
    Object? subCategory = freezed,
    Object? subSource = freezed,
  }) {
    return _then(
      _$OnFinanceChangeImpl(
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as int?,
        subCategory: freezed == subCategory
            ? _value.subCategory
            : subCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        subSource: freezed == subSource
            ? _value.subSource
            : subSource // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnFinanceChangeImpl implements _OnFinanceChange {
  const _$OnFinanceChangeImpl({this.price, this.subCategory, this.subSource});

  @override
  final int? price;
  @override
  final String? subCategory;
  @override
  final String? subSource;

  @override
  String toString() {
    return 'FinanceEvent.onFinanceChange(price: $price, subCategory: $subCategory, subSource: $subSource)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnFinanceChangeImpl &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.subCategory, subCategory) ||
                other.subCategory == subCategory) &&
            (identical(other.subSource, subSource) ||
                other.subSource == subSource));
  }

  @override
  int get hashCode => Object.hash(runtimeType, price, subCategory, subSource);

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnFinanceChangeImplCopyWith<_$OnFinanceChangeImpl> get copyWith =>
      __$$OnFinanceChangeImplCopyWithImpl<_$OnFinanceChangeImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime? date) onDateChange,
    required TResult Function(DateTime? time) onTimeChange,
    required TResult Function(String? source) onSourceChange,
    required TResult Function(String? category) onCategoryChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(
      int? price,
      String? subCategory,
      String? subSource,
    )
    onFinanceChange,
  }) {
    return onFinanceChange(price, subCategory, subSource);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime? date)? onDateChange,
    TResult? Function(DateTime? time)? onTimeChange,
    TResult? Function(String? source)? onSourceChange,
    TResult? Function(String? category)? onCategoryChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
  }) {
    return onFinanceChange?.call(price, subCategory, subSource);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime? date)? onDateChange,
    TResult Function(DateTime? time)? onTimeChange,
    TResult Function(String? source)? onSourceChange,
    TResult Function(String? category)? onCategoryChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? price, String? subCategory, String? subSource)?
    onFinanceChange,
    required TResult orElse(),
  }) {
    if (onFinanceChange != null) {
      return onFinanceChange(price, subCategory, subSource);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnDateChange value) onDateChange,
    required TResult Function(_OnTimeChange value) onTimeChange,
    required TResult Function(_OnSourceChange value) onSourceChange,
    required TResult Function(_OnCategoryChange value) onCategoryChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnFinanceChange value) onFinanceChange,
  }) {
    return onFinanceChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnDateChange value)? onDateChange,
    TResult? Function(_OnTimeChange value)? onTimeChange,
    TResult? Function(_OnSourceChange value)? onSourceChange,
    TResult? Function(_OnCategoryChange value)? onCategoryChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnFinanceChange value)? onFinanceChange,
  }) {
    return onFinanceChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnDateChange value)? onDateChange,
    TResult Function(_OnTimeChange value)? onTimeChange,
    TResult Function(_OnSourceChange value)? onSourceChange,
    TResult Function(_OnCategoryChange value)? onCategoryChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnFinanceChange value)? onFinanceChange,
    required TResult orElse(),
  }) {
    if (onFinanceChange != null) {
      return onFinanceChange(this);
    }
    return orElse();
  }
}

abstract class _OnFinanceChange implements FinanceEvent {
  const factory _OnFinanceChange({
    final int? price,
    final String? subCategory,
    final String? subSource,
  }) = _$OnFinanceChangeImpl;

  int? get price;
  String? get subCategory;
  String? get subSource;

  /// Create a copy of FinanceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnFinanceChangeImplCopyWith<_$OnFinanceChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FinanceState {
  PickerDateRange? get selectedDate => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;
  DateTime? get time => throw _privateConstructorUsedError;
  String? get selectedSource => throw _privateConstructorUsedError;
  String? get selectedCategory => throw _privateConstructorUsedError;
  String? get subCategory => throw _privateConstructorUsedError;
  String? get subSource => throw _privateConstructorUsedError;
  int? get price => throw _privateConstructorUsedError;

  /// Create a copy of FinanceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinanceStateCopyWith<FinanceState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanceStateCopyWith<$Res> {
  factory $FinanceStateCopyWith(
    FinanceState value,
    $Res Function(FinanceState) then,
  ) = _$FinanceStateCopyWithImpl<$Res, FinanceState>;
  @useResult
  $Res call({
    PickerDateRange? selectedDate,
    DateTime? date,
    DateTime? time,
    String? selectedSource,
    String? selectedCategory,
    String? subCategory,
    String? subSource,
    int? price,
  });
}

/// @nodoc
class _$FinanceStateCopyWithImpl<$Res, $Val extends FinanceState>
    implements $FinanceStateCopyWith<$Res> {
  _$FinanceStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedDate = freezed,
    Object? date = freezed,
    Object? time = freezed,
    Object? selectedSource = freezed,
    Object? selectedCategory = freezed,
    Object? subCategory = freezed,
    Object? subSource = freezed,
    Object? price = freezed,
  }) {
    return _then(
      _value.copyWith(
            selectedDate: freezed == selectedDate
                ? _value.selectedDate
                : selectedDate // ignore: cast_nullable_to_non_nullable
                      as PickerDateRange?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            time: freezed == time
                ? _value.time
                : time // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            selectedSource: freezed == selectedSource
                ? _value.selectedSource
                : selectedSource // ignore: cast_nullable_to_non_nullable
                      as String?,
            selectedCategory: freezed == selectedCategory
                ? _value.selectedCategory
                : selectedCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            subCategory: freezed == subCategory
                ? _value.subCategory
                : subCategory // ignore: cast_nullable_to_non_nullable
                      as String?,
            subSource: freezed == subSource
                ? _value.subSource
                : subSource // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinanceStateImplCopyWith<$Res>
    implements $FinanceStateCopyWith<$Res> {
  factory _$$FinanceStateImplCopyWith(
    _$FinanceStateImpl value,
    $Res Function(_$FinanceStateImpl) then,
  ) = __$$FinanceStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    PickerDateRange? selectedDate,
    DateTime? date,
    DateTime? time,
    String? selectedSource,
    String? selectedCategory,
    String? subCategory,
    String? subSource,
    int? price,
  });
}

/// @nodoc
class __$$FinanceStateImplCopyWithImpl<$Res>
    extends _$FinanceStateCopyWithImpl<$Res, _$FinanceStateImpl>
    implements _$$FinanceStateImplCopyWith<$Res> {
  __$$FinanceStateImplCopyWithImpl(
    _$FinanceStateImpl _value,
    $Res Function(_$FinanceStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedDate = freezed,
    Object? date = freezed,
    Object? time = freezed,
    Object? selectedSource = freezed,
    Object? selectedCategory = freezed,
    Object? subCategory = freezed,
    Object? subSource = freezed,
    Object? price = freezed,
  }) {
    return _then(
      _$FinanceStateImpl(
        selectedDate: freezed == selectedDate
            ? _value.selectedDate
            : selectedDate // ignore: cast_nullable_to_non_nullable
                  as PickerDateRange?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        time: freezed == time
            ? _value.time
            : time // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        selectedSource: freezed == selectedSource
            ? _value.selectedSource
            : selectedSource // ignore: cast_nullable_to_non_nullable
                  as String?,
        selectedCategory: freezed == selectedCategory
            ? _value.selectedCategory
            : selectedCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        subCategory: freezed == subCategory
            ? _value.subCategory
            : subCategory // ignore: cast_nullable_to_non_nullable
                  as String?,
        subSource: freezed == subSource
            ? _value.subSource
            : subSource // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

class _$FinanceStateImpl implements _FinanceState {
  const _$FinanceStateImpl({
    this.selectedDate = null,
    this.date = null,
    this.time = null,
    this.selectedSource = null,
    this.selectedCategory = null,
    this.subCategory = null,
    this.subSource = null,
    this.price = null,
  });

  @override
  @JsonKey()
  final PickerDateRange? selectedDate;
  @override
  @JsonKey()
  final DateTime? date;
  @override
  @JsonKey()
  final DateTime? time;
  @override
  @JsonKey()
  final String? selectedSource;
  @override
  @JsonKey()
  final String? selectedCategory;
  @override
  @JsonKey()
  final String? subCategory;
  @override
  @JsonKey()
  final String? subSource;
  @override
  @JsonKey()
  final int? price;

  @override
  String toString() {
    return 'FinanceState(selectedDate: $selectedDate, date: $date, time: $time, selectedSource: $selectedSource, selectedCategory: $selectedCategory, subCategory: $subCategory, subSource: $subSource, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinanceStateImpl &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.selectedSource, selectedSource) ||
                other.selectedSource == selectedSource) &&
            (identical(other.selectedCategory, selectedCategory) ||
                other.selectedCategory == selectedCategory) &&
            (identical(other.subCategory, subCategory) ||
                other.subCategory == subCategory) &&
            (identical(other.subSource, subSource) ||
                other.subSource == subSource) &&
            (identical(other.price, price) || other.price == price));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    selectedDate,
    date,
    time,
    selectedSource,
    selectedCategory,
    subCategory,
    subSource,
    price,
  );

  /// Create a copy of FinanceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinanceStateImplCopyWith<_$FinanceStateImpl> get copyWith =>
      __$$FinanceStateImplCopyWithImpl<_$FinanceStateImpl>(this, _$identity);
}

abstract class _FinanceState implements FinanceState {
  const factory _FinanceState({
    final PickerDateRange? selectedDate,
    final DateTime? date,
    final DateTime? time,
    final String? selectedSource,
    final String? selectedCategory,
    final String? subCategory,
    final String? subSource,
    final int? price,
  }) = _$FinanceStateImpl;

  @override
  PickerDateRange? get selectedDate;
  @override
  DateTime? get date;
  @override
  DateTime? get time;
  @override
  String? get selectedSource;
  @override
  String? get selectedCategory;
  @override
  String? get subCategory;
  @override
  String? get subSource;
  @override
  int? get price;

  /// Create a copy of FinanceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinanceStateImplCopyWith<_$FinanceStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
