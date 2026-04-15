// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filter_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FilterEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? type) onTypeChange,
    required TResult Function(String? size) onSizeChange,
    required TResult Function(String? service) onServiceChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(int? mode) onSelectedModeChange,
    required TResult Function() onReset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? type)? onTypeChange,
    TResult? Function(String? size)? onSizeChange,
    TResult? Function(String? service)? onServiceChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? mode)? onSelectedModeChange,
    TResult? Function()? onReset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? type)? onTypeChange,
    TResult Function(String? size)? onSizeChange,
    TResult Function(String? service)? onServiceChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? mode)? onSelectedModeChange,
    TResult Function()? onReset,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnTypeChange value) onTypeChange,
    required TResult Function(_OnSizeChange value) onSizeChange,
    required TResult Function(_OnServiceChange value) onServiceChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnSelectedModeChange value) onSelectedModeChange,
    required TResult Function(_OnReset value) onReset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnTypeChange value)? onTypeChange,
    TResult? Function(_OnSizeChange value)? onSizeChange,
    TResult? Function(_OnServiceChange value)? onServiceChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult? Function(_OnReset value)? onReset,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnTypeChange value)? onTypeChange,
    TResult Function(_OnSizeChange value)? onSizeChange,
    TResult Function(_OnServiceChange value)? onServiceChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult Function(_OnReset value)? onReset,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FilterEventCopyWith<$Res> {
  factory $FilterEventCopyWith(
    FilterEvent value,
    $Res Function(FilterEvent) then,
  ) = _$FilterEventCopyWithImpl<$Res, FilterEvent>;
}

/// @nodoc
class _$FilterEventCopyWithImpl<$Res, $Val extends FilterEvent>
    implements $FilterEventCopyWith<$Res> {
  _$FilterEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$OnTypeChangeImplCopyWith<$Res> {
  factory _$$OnTypeChangeImplCopyWith(
    _$OnTypeChangeImpl value,
    $Res Function(_$OnTypeChangeImpl) then,
  ) = __$$OnTypeChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? type});
}

/// @nodoc
class __$$OnTypeChangeImplCopyWithImpl<$Res>
    extends _$FilterEventCopyWithImpl<$Res, _$OnTypeChangeImpl>
    implements _$$OnTypeChangeImplCopyWith<$Res> {
  __$$OnTypeChangeImplCopyWithImpl(
    _$OnTypeChangeImpl _value,
    $Res Function(_$OnTypeChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = freezed}) {
    return _then(
      _$OnTypeChangeImpl(
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnTypeChangeImpl implements _OnTypeChange {
  const _$OnTypeChangeImpl({this.type});

  @override
  final String? type;

  @override
  String toString() {
    return 'FilterEvent.onTypeChange(type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnTypeChangeImpl &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnTypeChangeImplCopyWith<_$OnTypeChangeImpl> get copyWith =>
      __$$OnTypeChangeImplCopyWithImpl<_$OnTypeChangeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? type) onTypeChange,
    required TResult Function(String? size) onSizeChange,
    required TResult Function(String? service) onServiceChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(int? mode) onSelectedModeChange,
    required TResult Function() onReset,
  }) {
    return onTypeChange(type);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? type)? onTypeChange,
    TResult? Function(String? size)? onSizeChange,
    TResult? Function(String? service)? onServiceChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? mode)? onSelectedModeChange,
    TResult? Function()? onReset,
  }) {
    return onTypeChange?.call(type);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? type)? onTypeChange,
    TResult Function(String? size)? onSizeChange,
    TResult Function(String? service)? onServiceChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? mode)? onSelectedModeChange,
    TResult Function()? onReset,
    required TResult orElse(),
  }) {
    if (onTypeChange != null) {
      return onTypeChange(type);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnTypeChange value) onTypeChange,
    required TResult Function(_OnSizeChange value) onSizeChange,
    required TResult Function(_OnServiceChange value) onServiceChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnSelectedModeChange value) onSelectedModeChange,
    required TResult Function(_OnReset value) onReset,
  }) {
    return onTypeChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnTypeChange value)? onTypeChange,
    TResult? Function(_OnSizeChange value)? onSizeChange,
    TResult? Function(_OnServiceChange value)? onServiceChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult? Function(_OnReset value)? onReset,
  }) {
    return onTypeChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnTypeChange value)? onTypeChange,
    TResult Function(_OnSizeChange value)? onSizeChange,
    TResult Function(_OnServiceChange value)? onServiceChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult Function(_OnReset value)? onReset,
    required TResult orElse(),
  }) {
    if (onTypeChange != null) {
      return onTypeChange(this);
    }
    return orElse();
  }
}

abstract class _OnTypeChange implements FilterEvent {
  const factory _OnTypeChange({final String? type}) = _$OnTypeChangeImpl;

  String? get type;

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnTypeChangeImplCopyWith<_$OnTypeChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSizeChangeImplCopyWith<$Res> {
  factory _$$OnSizeChangeImplCopyWith(
    _$OnSizeChangeImpl value,
    $Res Function(_$OnSizeChangeImpl) then,
  ) = __$$OnSizeChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? size});
}

/// @nodoc
class __$$OnSizeChangeImplCopyWithImpl<$Res>
    extends _$FilterEventCopyWithImpl<$Res, _$OnSizeChangeImpl>
    implements _$$OnSizeChangeImplCopyWith<$Res> {
  __$$OnSizeChangeImplCopyWithImpl(
    _$OnSizeChangeImpl _value,
    $Res Function(_$OnSizeChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? size = freezed}) {
    return _then(
      _$OnSizeChangeImpl(
        size: freezed == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnSizeChangeImpl implements _OnSizeChange {
  const _$OnSizeChangeImpl({this.size});

  @override
  final String? size;

  @override
  String toString() {
    return 'FilterEvent.onSizeChange(size: $size)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSizeChangeImpl &&
            (identical(other.size, size) || other.size == size));
  }

  @override
  int get hashCode => Object.hash(runtimeType, size);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSizeChangeImplCopyWith<_$OnSizeChangeImpl> get copyWith =>
      __$$OnSizeChangeImplCopyWithImpl<_$OnSizeChangeImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? type) onTypeChange,
    required TResult Function(String? size) onSizeChange,
    required TResult Function(String? service) onServiceChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(int? mode) onSelectedModeChange,
    required TResult Function() onReset,
  }) {
    return onSizeChange(size);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? type)? onTypeChange,
    TResult? Function(String? size)? onSizeChange,
    TResult? Function(String? service)? onServiceChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? mode)? onSelectedModeChange,
    TResult? Function()? onReset,
  }) {
    return onSizeChange?.call(size);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? type)? onTypeChange,
    TResult Function(String? size)? onSizeChange,
    TResult Function(String? service)? onServiceChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? mode)? onSelectedModeChange,
    TResult Function()? onReset,
    required TResult orElse(),
  }) {
    if (onSizeChange != null) {
      return onSizeChange(size);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnTypeChange value) onTypeChange,
    required TResult Function(_OnSizeChange value) onSizeChange,
    required TResult Function(_OnServiceChange value) onServiceChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnSelectedModeChange value) onSelectedModeChange,
    required TResult Function(_OnReset value) onReset,
  }) {
    return onSizeChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnTypeChange value)? onTypeChange,
    TResult? Function(_OnSizeChange value)? onSizeChange,
    TResult? Function(_OnServiceChange value)? onServiceChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult? Function(_OnReset value)? onReset,
  }) {
    return onSizeChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnTypeChange value)? onTypeChange,
    TResult Function(_OnSizeChange value)? onSizeChange,
    TResult Function(_OnServiceChange value)? onServiceChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult Function(_OnReset value)? onReset,
    required TResult orElse(),
  }) {
    if (onSizeChange != null) {
      return onSizeChange(this);
    }
    return orElse();
  }
}

abstract class _OnSizeChange implements FilterEvent {
  const factory _OnSizeChange({final String? size}) = _$OnSizeChangeImpl;

  String? get size;

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSizeChangeImplCopyWith<_$OnSizeChangeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnServiceChangeImplCopyWith<$Res> {
  factory _$$OnServiceChangeImplCopyWith(
    _$OnServiceChangeImpl value,
    $Res Function(_$OnServiceChangeImpl) then,
  ) = __$$OnServiceChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? service});
}

/// @nodoc
class __$$OnServiceChangeImplCopyWithImpl<$Res>
    extends _$FilterEventCopyWithImpl<$Res, _$OnServiceChangeImpl>
    implements _$$OnServiceChangeImplCopyWith<$Res> {
  __$$OnServiceChangeImplCopyWithImpl(
    _$OnServiceChangeImpl _value,
    $Res Function(_$OnServiceChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? service = freezed}) {
    return _then(
      _$OnServiceChangeImpl(
        service: freezed == service
            ? _value.service
            : service // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnServiceChangeImpl implements _OnServiceChange {
  const _$OnServiceChangeImpl({this.service});

  @override
  final String? service;

  @override
  String toString() {
    return 'FilterEvent.onServiceChange(service: $service)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnServiceChangeImpl &&
            (identical(other.service, service) || other.service == service));
  }

  @override
  int get hashCode => Object.hash(runtimeType, service);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnServiceChangeImplCopyWith<_$OnServiceChangeImpl> get copyWith =>
      __$$OnServiceChangeImplCopyWithImpl<_$OnServiceChangeImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? type) onTypeChange,
    required TResult Function(String? size) onSizeChange,
    required TResult Function(String? service) onServiceChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(int? mode) onSelectedModeChange,
    required TResult Function() onReset,
  }) {
    return onServiceChange(service);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? type)? onTypeChange,
    TResult? Function(String? size)? onSizeChange,
    TResult? Function(String? service)? onServiceChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? mode)? onSelectedModeChange,
    TResult? Function()? onReset,
  }) {
    return onServiceChange?.call(service);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? type)? onTypeChange,
    TResult Function(String? size)? onSizeChange,
    TResult Function(String? service)? onServiceChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? mode)? onSelectedModeChange,
    TResult Function()? onReset,
    required TResult orElse(),
  }) {
    if (onServiceChange != null) {
      return onServiceChange(service);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnTypeChange value) onTypeChange,
    required TResult Function(_OnSizeChange value) onSizeChange,
    required TResult Function(_OnServiceChange value) onServiceChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnSelectedModeChange value) onSelectedModeChange,
    required TResult Function(_OnReset value) onReset,
  }) {
    return onServiceChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnTypeChange value)? onTypeChange,
    TResult? Function(_OnSizeChange value)? onSizeChange,
    TResult? Function(_OnServiceChange value)? onServiceChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult? Function(_OnReset value)? onReset,
  }) {
    return onServiceChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnTypeChange value)? onTypeChange,
    TResult Function(_OnSizeChange value)? onSizeChange,
    TResult Function(_OnServiceChange value)? onServiceChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult Function(_OnReset value)? onReset,
    required TResult orElse(),
  }) {
    if (onServiceChange != null) {
      return onServiceChange(this);
    }
    return orElse();
  }
}

abstract class _OnServiceChange implements FilterEvent {
  const factory _OnServiceChange({final String? service}) =
      _$OnServiceChangeImpl;

  String? get service;

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnServiceChangeImplCopyWith<_$OnServiceChangeImpl> get copyWith =>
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
    extends _$FilterEventCopyWithImpl<$Res, _$OnSelectedDateChangeImpl>
    implements _$$OnSelectedDateChangeImplCopyWith<$Res> {
  __$$OnSelectedDateChangeImplCopyWithImpl(
    _$OnSelectedDateChangeImpl _value,
    $Res Function(_$OnSelectedDateChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilterEvent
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
    return 'FilterEvent.onSelectedDateChange(selectedDate: $selectedDate)';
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

  /// Create a copy of FilterEvent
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
    required TResult Function(String? type) onTypeChange,
    required TResult Function(String? size) onSizeChange,
    required TResult Function(String? service) onServiceChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(int? mode) onSelectedModeChange,
    required TResult Function() onReset,
  }) {
    return onSelectedDateChange(selectedDate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? type)? onTypeChange,
    TResult? Function(String? size)? onSizeChange,
    TResult? Function(String? service)? onServiceChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? mode)? onSelectedModeChange,
    TResult? Function()? onReset,
  }) {
    return onSelectedDateChange?.call(selectedDate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? type)? onTypeChange,
    TResult Function(String? size)? onSizeChange,
    TResult Function(String? service)? onServiceChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? mode)? onSelectedModeChange,
    TResult Function()? onReset,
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
    required TResult Function(_OnTypeChange value) onTypeChange,
    required TResult Function(_OnSizeChange value) onSizeChange,
    required TResult Function(_OnServiceChange value) onServiceChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnSelectedModeChange value) onSelectedModeChange,
    required TResult Function(_OnReset value) onReset,
  }) {
    return onSelectedDateChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnTypeChange value)? onTypeChange,
    TResult? Function(_OnSizeChange value)? onSizeChange,
    TResult? Function(_OnServiceChange value)? onServiceChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult? Function(_OnReset value)? onReset,
  }) {
    return onSelectedDateChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnTypeChange value)? onTypeChange,
    TResult Function(_OnSizeChange value)? onSizeChange,
    TResult Function(_OnServiceChange value)? onServiceChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult Function(_OnReset value)? onReset,
    required TResult orElse(),
  }) {
    if (onSelectedDateChange != null) {
      return onSelectedDateChange(this);
    }
    return orElse();
  }
}

abstract class _OnSelectedDateChange implements FilterEvent {
  const factory _OnSelectedDateChange({final PickerDateRange? selectedDate}) =
      _$OnSelectedDateChangeImpl;

  PickerDateRange? get selectedDate;

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSelectedDateChangeImplCopyWith<_$OnSelectedDateChangeImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSelectedModeChangeImplCopyWith<$Res> {
  factory _$$OnSelectedModeChangeImplCopyWith(
    _$OnSelectedModeChangeImpl value,
    $Res Function(_$OnSelectedModeChangeImpl) then,
  ) = __$$OnSelectedModeChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? mode});
}

/// @nodoc
class __$$OnSelectedModeChangeImplCopyWithImpl<$Res>
    extends _$FilterEventCopyWithImpl<$Res, _$OnSelectedModeChangeImpl>
    implements _$$OnSelectedModeChangeImplCopyWith<$Res> {
  __$$OnSelectedModeChangeImplCopyWithImpl(
    _$OnSelectedModeChangeImpl _value,
    $Res Function(_$OnSelectedModeChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? mode = freezed}) {
    return _then(
      _$OnSelectedModeChangeImpl(
        mode: freezed == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

class _$OnSelectedModeChangeImpl implements _OnSelectedModeChange {
  const _$OnSelectedModeChangeImpl({this.mode});

  @override
  final int? mode;

  @override
  String toString() {
    return 'FilterEvent.onSelectedModeChange(mode: $mode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSelectedModeChangeImpl &&
            (identical(other.mode, mode) || other.mode == mode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mode);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSelectedModeChangeImplCopyWith<_$OnSelectedModeChangeImpl>
  get copyWith =>
      __$$OnSelectedModeChangeImplCopyWithImpl<_$OnSelectedModeChangeImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? type) onTypeChange,
    required TResult Function(String? size) onSizeChange,
    required TResult Function(String? service) onServiceChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(int? mode) onSelectedModeChange,
    required TResult Function() onReset,
  }) {
    return onSelectedModeChange(mode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? type)? onTypeChange,
    TResult? Function(String? size)? onSizeChange,
    TResult? Function(String? service)? onServiceChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? mode)? onSelectedModeChange,
    TResult? Function()? onReset,
  }) {
    return onSelectedModeChange?.call(mode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? type)? onTypeChange,
    TResult Function(String? size)? onSizeChange,
    TResult Function(String? service)? onServiceChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? mode)? onSelectedModeChange,
    TResult Function()? onReset,
    required TResult orElse(),
  }) {
    if (onSelectedModeChange != null) {
      return onSelectedModeChange(mode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnTypeChange value) onTypeChange,
    required TResult Function(_OnSizeChange value) onSizeChange,
    required TResult Function(_OnServiceChange value) onServiceChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnSelectedModeChange value) onSelectedModeChange,
    required TResult Function(_OnReset value) onReset,
  }) {
    return onSelectedModeChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnTypeChange value)? onTypeChange,
    TResult? Function(_OnSizeChange value)? onSizeChange,
    TResult? Function(_OnServiceChange value)? onServiceChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult? Function(_OnReset value)? onReset,
  }) {
    return onSelectedModeChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnTypeChange value)? onTypeChange,
    TResult Function(_OnSizeChange value)? onSizeChange,
    TResult Function(_OnServiceChange value)? onServiceChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult Function(_OnReset value)? onReset,
    required TResult orElse(),
  }) {
    if (onSelectedModeChange != null) {
      return onSelectedModeChange(this);
    }
    return orElse();
  }
}

abstract class _OnSelectedModeChange implements FilterEvent {
  const factory _OnSelectedModeChange({final int? mode}) =
      _$OnSelectedModeChangeImpl;

  int? get mode;

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSelectedModeChangeImplCopyWith<_$OnSelectedModeChangeImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnResetImplCopyWith<$Res> {
  factory _$$OnResetImplCopyWith(
    _$OnResetImpl value,
    $Res Function(_$OnResetImpl) then,
  ) = __$$OnResetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OnResetImplCopyWithImpl<$Res>
    extends _$FilterEventCopyWithImpl<$Res, _$OnResetImpl>
    implements _$$OnResetImplCopyWith<$Res> {
  __$$OnResetImplCopyWithImpl(
    _$OnResetImpl _value,
    $Res Function(_$OnResetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$OnResetImpl implements _OnReset {
  const _$OnResetImpl();

  @override
  String toString() {
    return 'FilterEvent.onReset()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OnResetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? type) onTypeChange,
    required TResult Function(String? size) onSizeChange,
    required TResult Function(String? service) onServiceChange,
    required TResult Function(PickerDateRange? selectedDate)
    onSelectedDateChange,
    required TResult Function(int? mode) onSelectedModeChange,
    required TResult Function() onReset,
  }) {
    return onReset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? type)? onTypeChange,
    TResult? Function(String? size)? onSizeChange,
    TResult? Function(String? service)? onServiceChange,
    TResult? Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult? Function(int? mode)? onSelectedModeChange,
    TResult? Function()? onReset,
  }) {
    return onReset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? type)? onTypeChange,
    TResult Function(String? size)? onSizeChange,
    TResult Function(String? service)? onServiceChange,
    TResult Function(PickerDateRange? selectedDate)? onSelectedDateChange,
    TResult Function(int? mode)? onSelectedModeChange,
    TResult Function()? onReset,
    required TResult orElse(),
  }) {
    if (onReset != null) {
      return onReset();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnTypeChange value) onTypeChange,
    required TResult Function(_OnSizeChange value) onSizeChange,
    required TResult Function(_OnServiceChange value) onServiceChange,
    required TResult Function(_OnSelectedDateChange value) onSelectedDateChange,
    required TResult Function(_OnSelectedModeChange value) onSelectedModeChange,
    required TResult Function(_OnReset value) onReset,
  }) {
    return onReset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnTypeChange value)? onTypeChange,
    TResult? Function(_OnSizeChange value)? onSizeChange,
    TResult? Function(_OnServiceChange value)? onServiceChange,
    TResult? Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult? Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult? Function(_OnReset value)? onReset,
  }) {
    return onReset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnTypeChange value)? onTypeChange,
    TResult Function(_OnSizeChange value)? onSizeChange,
    TResult Function(_OnServiceChange value)? onServiceChange,
    TResult Function(_OnSelectedDateChange value)? onSelectedDateChange,
    TResult Function(_OnSelectedModeChange value)? onSelectedModeChange,
    TResult Function(_OnReset value)? onReset,
    required TResult orElse(),
  }) {
    if (onReset != null) {
      return onReset(this);
    }
    return orElse();
  }
}

abstract class _OnReset implements FilterEvent {
  const factory _OnReset() = _$OnResetImpl;
}

/// @nodoc
mixin _$FilterState {
  String? get selectedType => throw _privateConstructorUsedError;
  Set<String>? get selectedServices => throw _privateConstructorUsedError;
  PickerDateRange? get selectedDate => throw _privateConstructorUsedError;
  int? get mode => throw _privateConstructorUsedError;
  String? get selectedSize => throw _privateConstructorUsedError;

  /// Create a copy of FilterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FilterStateCopyWith<FilterState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FilterStateCopyWith<$Res> {
  factory $FilterStateCopyWith(
    FilterState value,
    $Res Function(FilterState) then,
  ) = _$FilterStateCopyWithImpl<$Res, FilterState>;
  @useResult
  $Res call({
    String? selectedType,
    Set<String>? selectedServices,
    PickerDateRange? selectedDate,
    int? mode,
    String? selectedSize,
  });
}

/// @nodoc
class _$FilterStateCopyWithImpl<$Res, $Val extends FilterState>
    implements $FilterStateCopyWith<$Res> {
  _$FilterStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FilterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedType = freezed,
    Object? selectedServices = freezed,
    Object? selectedDate = freezed,
    Object? mode = freezed,
    Object? selectedSize = freezed,
  }) {
    return _then(
      _value.copyWith(
            selectedType: freezed == selectedType
                ? _value.selectedType
                : selectedType // ignore: cast_nullable_to_non_nullable
                      as String?,
            selectedServices: freezed == selectedServices
                ? _value.selectedServices
                : selectedServices // ignore: cast_nullable_to_non_nullable
                      as Set<String>?,
            selectedDate: freezed == selectedDate
                ? _value.selectedDate
                : selectedDate // ignore: cast_nullable_to_non_nullable
                      as PickerDateRange?,
            mode: freezed == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as int?,
            selectedSize: freezed == selectedSize
                ? _value.selectedSize
                : selectedSize // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FilterStateImplCopyWith<$Res>
    implements $FilterStateCopyWith<$Res> {
  factory _$$FilterStateImplCopyWith(
    _$FilterStateImpl value,
    $Res Function(_$FilterStateImpl) then,
  ) = __$$FilterStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? selectedType,
    Set<String>? selectedServices,
    PickerDateRange? selectedDate,
    int? mode,
    String? selectedSize,
  });
}

/// @nodoc
class __$$FilterStateImplCopyWithImpl<$Res>
    extends _$FilterStateCopyWithImpl<$Res, _$FilterStateImpl>
    implements _$$FilterStateImplCopyWith<$Res> {
  __$$FilterStateImplCopyWithImpl(
    _$FilterStateImpl _value,
    $Res Function(_$FilterStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedType = freezed,
    Object? selectedServices = freezed,
    Object? selectedDate = freezed,
    Object? mode = freezed,
    Object? selectedSize = freezed,
  }) {
    return _then(
      _$FilterStateImpl(
        selectedType: freezed == selectedType
            ? _value.selectedType
            : selectedType // ignore: cast_nullable_to_non_nullable
                  as String?,
        selectedServices: freezed == selectedServices
            ? _value._selectedServices
            : selectedServices // ignore: cast_nullable_to_non_nullable
                  as Set<String>?,
        selectedDate: freezed == selectedDate
            ? _value.selectedDate
            : selectedDate // ignore: cast_nullable_to_non_nullable
                  as PickerDateRange?,
        mode: freezed == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as int?,
        selectedSize: freezed == selectedSize
            ? _value.selectedSize
            : selectedSize // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$FilterStateImpl implements _FilterState {
  const _$FilterStateImpl({
    this.selectedType = 'Semua',
    final Set<String>? selectedServices = const {},
    this.selectedDate = null,
    this.mode = 0,
    this.selectedSize = 'Small',
  }) : _selectedServices = selectedServices;

  @override
  @JsonKey()
  final String? selectedType;
  final Set<String>? _selectedServices;
  @override
  @JsonKey()
  Set<String>? get selectedServices {
    final value = _selectedServices;
    if (value == null) return null;
    if (_selectedServices is EqualUnmodifiableSetView) return _selectedServices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(value);
  }

  @override
  @JsonKey()
  final PickerDateRange? selectedDate;
  @override
  @JsonKey()
  final int? mode;
  @override
  @JsonKey()
  final String? selectedSize;

  @override
  String toString() {
    return 'FilterState(selectedType: $selectedType, selectedServices: $selectedServices, selectedDate: $selectedDate, mode: $mode, selectedSize: $selectedSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterStateImpl &&
            (identical(other.selectedType, selectedType) ||
                other.selectedType == selectedType) &&
            const DeepCollectionEquality().equals(
              other._selectedServices,
              _selectedServices,
            ) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.selectedSize, selectedSize) ||
                other.selectedSize == selectedSize));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    selectedType,
    const DeepCollectionEquality().hash(_selectedServices),
    selectedDate,
    mode,
    selectedSize,
  );

  /// Create a copy of FilterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterStateImplCopyWith<_$FilterStateImpl> get copyWith =>
      __$$FilterStateImplCopyWithImpl<_$FilterStateImpl>(this, _$identity);
}

abstract class _FilterState implements FilterState {
  const factory _FilterState({
    final String? selectedType,
    final Set<String>? selectedServices,
    final PickerDateRange? selectedDate,
    final int? mode,
    final String? selectedSize,
  }) = _$FilterStateImpl;

  @override
  String? get selectedType;
  @override
  Set<String>? get selectedServices;
  @override
  PickerDateRange? get selectedDate;
  @override
  int? get mode;
  @override
  String? get selectedSize;

  /// Create a copy of FilterState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterStateImplCopyWith<_$FilterStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
