// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$StockEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Stock? stock) onAddStock,
    required TResult Function(Stock? stock) onEditStock,
    required TResult Function(String query) onSearchStock,
    required TResult Function() onResetStatus,
    required TResult Function() onLoad,
    required TResult Function(Completer<void> completer) onLoadAndWait,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Stock? stock)? onAddStock,
    TResult? Function(Stock? stock)? onEditStock,
    TResult? Function(String query)? onSearchStock,
    TResult? Function()? onResetStatus,
    TResult? Function()? onLoad,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Stock? stock)? onAddStock,
    TResult Function(Stock? stock)? onEditStock,
    TResult Function(String query)? onSearchStock,
    TResult Function()? onResetStatus,
    TResult Function()? onLoad,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddStock value) onAddStock,
    required TResult Function(_OnEditStock value) onEditStock,
    required TResult Function(_OnSearchStock value) onSearchStock,
    required TResult Function(_OnResetStatus value) onResetStatus,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddStock value)? onAddStock,
    TResult? Function(_OnEditStock value)? onEditStock,
    TResult? Function(_OnSearchStock value)? onSearchStock,
    TResult? Function(_OnResetStatus value)? onResetStatus,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddStock value)? onAddStock,
    TResult Function(_OnEditStock value)? onEditStock,
    TResult Function(_OnSearchStock value)? onSearchStock,
    TResult Function(_OnResetStatus value)? onResetStatus,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockEventCopyWith<$Res> {
  factory $StockEventCopyWith(
    StockEvent value,
    $Res Function(StockEvent) then,
  ) = _$StockEventCopyWithImpl<$Res, StockEvent>;
}

/// @nodoc
class _$StockEventCopyWithImpl<$Res, $Val extends StockEvent>
    implements $StockEventCopyWith<$Res> {
  _$StockEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$OnAddStockImplCopyWith<$Res> {
  factory _$$OnAddStockImplCopyWith(
    _$OnAddStockImpl value,
    $Res Function(_$OnAddStockImpl) then,
  ) = __$$OnAddStockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Stock? stock});

  $StockCopyWith<$Res>? get stock;
}

/// @nodoc
class __$$OnAddStockImplCopyWithImpl<$Res>
    extends _$StockEventCopyWithImpl<$Res, _$OnAddStockImpl>
    implements _$$OnAddStockImplCopyWith<$Res> {
  __$$OnAddStockImplCopyWithImpl(
    _$OnAddStockImpl _value,
    $Res Function(_$OnAddStockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stock = freezed}) {
    return _then(
      _$OnAddStockImpl(
        stock: freezed == stock
            ? _value.stock
            : stock // ignore: cast_nullable_to_non_nullable
                  as Stock?,
      ),
    );
  }

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCopyWith<$Res>? get stock {
    if (_value.stock == null) {
      return null;
    }

    return $StockCopyWith<$Res>(_value.stock!, (value) {
      return _then(_value.copyWith(stock: value));
    });
  }
}

/// @nodoc

class _$OnAddStockImpl with DiagnosticableTreeMixin implements _OnAddStock {
  const _$OnAddStockImpl({this.stock});

  @override
  final Stock? stock;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StockEvent.onAddStock(stock: $stock)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StockEvent.onAddStock'))
      ..add(DiagnosticsProperty('stock', stock));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnAddStockImpl &&
            (identical(other.stock, stock) || other.stock == stock));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stock);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnAddStockImplCopyWith<_$OnAddStockImpl> get copyWith =>
      __$$OnAddStockImplCopyWithImpl<_$OnAddStockImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Stock? stock) onAddStock,
    required TResult Function(Stock? stock) onEditStock,
    required TResult Function(String query) onSearchStock,
    required TResult Function() onResetStatus,
    required TResult Function() onLoad,
    required TResult Function(Completer<void> completer) onLoadAndWait,
  }) {
    return onAddStock(stock);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Stock? stock)? onAddStock,
    TResult? Function(Stock? stock)? onEditStock,
    TResult? Function(String query)? onSearchStock,
    TResult? Function()? onResetStatus,
    TResult? Function()? onLoad,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
  }) {
    return onAddStock?.call(stock);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Stock? stock)? onAddStock,
    TResult Function(Stock? stock)? onEditStock,
    TResult Function(String query)? onSearchStock,
    TResult Function()? onResetStatus,
    TResult Function()? onLoad,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onAddStock != null) {
      return onAddStock(stock);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddStock value) onAddStock,
    required TResult Function(_OnEditStock value) onEditStock,
    required TResult Function(_OnSearchStock value) onSearchStock,
    required TResult Function(_OnResetStatus value) onResetStatus,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
  }) {
    return onAddStock(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddStock value)? onAddStock,
    TResult? Function(_OnEditStock value)? onEditStock,
    TResult? Function(_OnSearchStock value)? onSearchStock,
    TResult? Function(_OnResetStatus value)? onResetStatus,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
  }) {
    return onAddStock?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddStock value)? onAddStock,
    TResult Function(_OnEditStock value)? onEditStock,
    TResult Function(_OnSearchStock value)? onSearchStock,
    TResult Function(_OnResetStatus value)? onResetStatus,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onAddStock != null) {
      return onAddStock(this);
    }
    return orElse();
  }
}

abstract class _OnAddStock implements StockEvent {
  const factory _OnAddStock({final Stock? stock}) = _$OnAddStockImpl;

  Stock? get stock;

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnAddStockImplCopyWith<_$OnAddStockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnEditStockImplCopyWith<$Res> {
  factory _$$OnEditStockImplCopyWith(
    _$OnEditStockImpl value,
    $Res Function(_$OnEditStockImpl) then,
  ) = __$$OnEditStockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Stock? stock});

  $StockCopyWith<$Res>? get stock;
}

/// @nodoc
class __$$OnEditStockImplCopyWithImpl<$Res>
    extends _$StockEventCopyWithImpl<$Res, _$OnEditStockImpl>
    implements _$$OnEditStockImplCopyWith<$Res> {
  __$$OnEditStockImplCopyWithImpl(
    _$OnEditStockImpl _value,
    $Res Function(_$OnEditStockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stock = freezed}) {
    return _then(
      _$OnEditStockImpl(
        stock: freezed == stock
            ? _value.stock
            : stock // ignore: cast_nullable_to_non_nullable
                  as Stock?,
      ),
    );
  }

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCopyWith<$Res>? get stock {
    if (_value.stock == null) {
      return null;
    }

    return $StockCopyWith<$Res>(_value.stock!, (value) {
      return _then(_value.copyWith(stock: value));
    });
  }
}

/// @nodoc

class _$OnEditStockImpl with DiagnosticableTreeMixin implements _OnEditStock {
  const _$OnEditStockImpl({this.stock});

  @override
  final Stock? stock;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StockEvent.onEditStock(stock: $stock)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StockEvent.onEditStock'))
      ..add(DiagnosticsProperty('stock', stock));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnEditStockImpl &&
            (identical(other.stock, stock) || other.stock == stock));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stock);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnEditStockImplCopyWith<_$OnEditStockImpl> get copyWith =>
      __$$OnEditStockImplCopyWithImpl<_$OnEditStockImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Stock? stock) onAddStock,
    required TResult Function(Stock? stock) onEditStock,
    required TResult Function(String query) onSearchStock,
    required TResult Function() onResetStatus,
    required TResult Function() onLoad,
    required TResult Function(Completer<void> completer) onLoadAndWait,
  }) {
    return onEditStock(stock);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Stock? stock)? onAddStock,
    TResult? Function(Stock? stock)? onEditStock,
    TResult? Function(String query)? onSearchStock,
    TResult? Function()? onResetStatus,
    TResult? Function()? onLoad,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
  }) {
    return onEditStock?.call(stock);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Stock? stock)? onAddStock,
    TResult Function(Stock? stock)? onEditStock,
    TResult Function(String query)? onSearchStock,
    TResult Function()? onResetStatus,
    TResult Function()? onLoad,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onEditStock != null) {
      return onEditStock(stock);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddStock value) onAddStock,
    required TResult Function(_OnEditStock value) onEditStock,
    required TResult Function(_OnSearchStock value) onSearchStock,
    required TResult Function(_OnResetStatus value) onResetStatus,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
  }) {
    return onEditStock(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddStock value)? onAddStock,
    TResult? Function(_OnEditStock value)? onEditStock,
    TResult? Function(_OnSearchStock value)? onSearchStock,
    TResult? Function(_OnResetStatus value)? onResetStatus,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
  }) {
    return onEditStock?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddStock value)? onAddStock,
    TResult Function(_OnEditStock value)? onEditStock,
    TResult Function(_OnSearchStock value)? onSearchStock,
    TResult Function(_OnResetStatus value)? onResetStatus,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onEditStock != null) {
      return onEditStock(this);
    }
    return orElse();
  }
}

abstract class _OnEditStock implements StockEvent {
  const factory _OnEditStock({final Stock? stock}) = _$OnEditStockImpl;

  Stock? get stock;

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnEditStockImplCopyWith<_$OnEditStockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSearchStockImplCopyWith<$Res> {
  factory _$$OnSearchStockImplCopyWith(
    _$OnSearchStockImpl value,
    $Res Function(_$OnSearchStockImpl) then,
  ) = __$$OnSearchStockImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$$OnSearchStockImplCopyWithImpl<$Res>
    extends _$StockEventCopyWithImpl<$Res, _$OnSearchStockImpl>
    implements _$$OnSearchStockImplCopyWith<$Res> {
  __$$OnSearchStockImplCopyWithImpl(
    _$OnSearchStockImpl _value,
    $Res Function(_$OnSearchStockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? query = null}) {
    return _then(
      _$OnSearchStockImpl(
        query: null == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$OnSearchStockImpl
    with DiagnosticableTreeMixin
    implements _OnSearchStock {
  const _$OnSearchStockImpl({required this.query});

  @override
  final String query;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StockEvent.onSearchStock(query: $query)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StockEvent.onSearchStock'))
      ..add(DiagnosticsProperty('query', query));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSearchStockImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSearchStockImplCopyWith<_$OnSearchStockImpl> get copyWith =>
      __$$OnSearchStockImplCopyWithImpl<_$OnSearchStockImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Stock? stock) onAddStock,
    required TResult Function(Stock? stock) onEditStock,
    required TResult Function(String query) onSearchStock,
    required TResult Function() onResetStatus,
    required TResult Function() onLoad,
    required TResult Function(Completer<void> completer) onLoadAndWait,
  }) {
    return onSearchStock(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Stock? stock)? onAddStock,
    TResult? Function(Stock? stock)? onEditStock,
    TResult? Function(String query)? onSearchStock,
    TResult? Function()? onResetStatus,
    TResult? Function()? onLoad,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
  }) {
    return onSearchStock?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Stock? stock)? onAddStock,
    TResult Function(Stock? stock)? onEditStock,
    TResult Function(String query)? onSearchStock,
    TResult Function()? onResetStatus,
    TResult Function()? onLoad,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onSearchStock != null) {
      return onSearchStock(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddStock value) onAddStock,
    required TResult Function(_OnEditStock value) onEditStock,
    required TResult Function(_OnSearchStock value) onSearchStock,
    required TResult Function(_OnResetStatus value) onResetStatus,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
  }) {
    return onSearchStock(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddStock value)? onAddStock,
    TResult? Function(_OnEditStock value)? onEditStock,
    TResult? Function(_OnSearchStock value)? onSearchStock,
    TResult? Function(_OnResetStatus value)? onResetStatus,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
  }) {
    return onSearchStock?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddStock value)? onAddStock,
    TResult Function(_OnEditStock value)? onEditStock,
    TResult Function(_OnSearchStock value)? onSearchStock,
    TResult Function(_OnResetStatus value)? onResetStatus,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onSearchStock != null) {
      return onSearchStock(this);
    }
    return orElse();
  }
}

abstract class _OnSearchStock implements StockEvent {
  const factory _OnSearchStock({required final String query}) =
      _$OnSearchStockImpl;

  String get query;

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSearchStockImplCopyWith<_$OnSearchStockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnResetStatusImplCopyWith<$Res> {
  factory _$$OnResetStatusImplCopyWith(
    _$OnResetStatusImpl value,
    $Res Function(_$OnResetStatusImpl) then,
  ) = __$$OnResetStatusImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OnResetStatusImplCopyWithImpl<$Res>
    extends _$StockEventCopyWithImpl<$Res, _$OnResetStatusImpl>
    implements _$$OnResetStatusImplCopyWith<$Res> {
  __$$OnResetStatusImplCopyWithImpl(
    _$OnResetStatusImpl _value,
    $Res Function(_$OnResetStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$OnResetStatusImpl
    with DiagnosticableTreeMixin
    implements _OnResetStatus {
  const _$OnResetStatusImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StockEvent.onResetStatus()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'StockEvent.onResetStatus'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OnResetStatusImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Stock? stock) onAddStock,
    required TResult Function(Stock? stock) onEditStock,
    required TResult Function(String query) onSearchStock,
    required TResult Function() onResetStatus,
    required TResult Function() onLoad,
    required TResult Function(Completer<void> completer) onLoadAndWait,
  }) {
    return onResetStatus();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Stock? stock)? onAddStock,
    TResult? Function(Stock? stock)? onEditStock,
    TResult? Function(String query)? onSearchStock,
    TResult? Function()? onResetStatus,
    TResult? Function()? onLoad,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
  }) {
    return onResetStatus?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Stock? stock)? onAddStock,
    TResult Function(Stock? stock)? onEditStock,
    TResult Function(String query)? onSearchStock,
    TResult Function()? onResetStatus,
    TResult Function()? onLoad,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onResetStatus != null) {
      return onResetStatus();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddStock value) onAddStock,
    required TResult Function(_OnEditStock value) onEditStock,
    required TResult Function(_OnSearchStock value) onSearchStock,
    required TResult Function(_OnResetStatus value) onResetStatus,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
  }) {
    return onResetStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddStock value)? onAddStock,
    TResult? Function(_OnEditStock value)? onEditStock,
    TResult? Function(_OnSearchStock value)? onSearchStock,
    TResult? Function(_OnResetStatus value)? onResetStatus,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
  }) {
    return onResetStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddStock value)? onAddStock,
    TResult Function(_OnEditStock value)? onEditStock,
    TResult Function(_OnSearchStock value)? onSearchStock,
    TResult Function(_OnResetStatus value)? onResetStatus,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onResetStatus != null) {
      return onResetStatus(this);
    }
    return orElse();
  }
}

abstract class _OnResetStatus implements StockEvent {
  const factory _OnResetStatus() = _$OnResetStatusImpl;
}

/// @nodoc
abstract class _$$OnLoadImplCopyWith<$Res> {
  factory _$$OnLoadImplCopyWith(
    _$OnLoadImpl value,
    $Res Function(_$OnLoadImpl) then,
  ) = __$$OnLoadImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OnLoadImplCopyWithImpl<$Res>
    extends _$StockEventCopyWithImpl<$Res, _$OnLoadImpl>
    implements _$$OnLoadImplCopyWith<$Res> {
  __$$OnLoadImplCopyWithImpl(
    _$OnLoadImpl _value,
    $Res Function(_$OnLoadImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$OnLoadImpl with DiagnosticableTreeMixin implements _OnLoad {
  const _$OnLoadImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StockEvent.onLoad()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'StockEvent.onLoad'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OnLoadImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Stock? stock) onAddStock,
    required TResult Function(Stock? stock) onEditStock,
    required TResult Function(String query) onSearchStock,
    required TResult Function() onResetStatus,
    required TResult Function() onLoad,
    required TResult Function(Completer<void> completer) onLoadAndWait,
  }) {
    return onLoad();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Stock? stock)? onAddStock,
    TResult? Function(Stock? stock)? onEditStock,
    TResult? Function(String query)? onSearchStock,
    TResult? Function()? onResetStatus,
    TResult? Function()? onLoad,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
  }) {
    return onLoad?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Stock? stock)? onAddStock,
    TResult Function(Stock? stock)? onEditStock,
    TResult Function(String query)? onSearchStock,
    TResult Function()? onResetStatus,
    TResult Function()? onLoad,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onLoad != null) {
      return onLoad();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddStock value) onAddStock,
    required TResult Function(_OnEditStock value) onEditStock,
    required TResult Function(_OnSearchStock value) onSearchStock,
    required TResult Function(_OnResetStatus value) onResetStatus,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
  }) {
    return onLoad(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddStock value)? onAddStock,
    TResult? Function(_OnEditStock value)? onEditStock,
    TResult? Function(_OnSearchStock value)? onSearchStock,
    TResult? Function(_OnResetStatus value)? onResetStatus,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
  }) {
    return onLoad?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddStock value)? onAddStock,
    TResult Function(_OnEditStock value)? onEditStock,
    TResult Function(_OnSearchStock value)? onSearchStock,
    TResult Function(_OnResetStatus value)? onResetStatus,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onLoad != null) {
      return onLoad(this);
    }
    return orElse();
  }
}

abstract class _OnLoad implements StockEvent {
  const factory _OnLoad() = _$OnLoadImpl;
}

/// @nodoc
abstract class _$$OnLoadAndWaitImplCopyWith<$Res> {
  factory _$$OnLoadAndWaitImplCopyWith(
    _$OnLoadAndWaitImpl value,
    $Res Function(_$OnLoadAndWaitImpl) then,
  ) = __$$OnLoadAndWaitImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Completer<void> completer});
}

/// @nodoc
class __$$OnLoadAndWaitImplCopyWithImpl<$Res>
    extends _$StockEventCopyWithImpl<$Res, _$OnLoadAndWaitImpl>
    implements _$$OnLoadAndWaitImplCopyWith<$Res> {
  __$$OnLoadAndWaitImplCopyWithImpl(
    _$OnLoadAndWaitImpl _value,
    $Res Function(_$OnLoadAndWaitImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? completer = null}) {
    return _then(
      _$OnLoadAndWaitImpl(
        completer: null == completer
            ? _value.completer
            : completer // ignore: cast_nullable_to_non_nullable
                  as Completer<void>,
      ),
    );
  }
}

/// @nodoc

class _$OnLoadAndWaitImpl
    with DiagnosticableTreeMixin
    implements _OnLoadAndWait {
  const _$OnLoadAndWaitImpl({required this.completer});

  @override
  final Completer<void> completer;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StockEvent.onLoadAndWait(completer: $completer)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StockEvent.onLoadAndWait'))
      ..add(DiagnosticsProperty('completer', completer));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnLoadAndWaitImpl &&
            (identical(other.completer, completer) ||
                other.completer == completer));
  }

  @override
  int get hashCode => Object.hash(runtimeType, completer);

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnLoadAndWaitImplCopyWith<_$OnLoadAndWaitImpl> get copyWith =>
      __$$OnLoadAndWaitImplCopyWithImpl<_$OnLoadAndWaitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Stock? stock) onAddStock,
    required TResult Function(Stock? stock) onEditStock,
    required TResult Function(String query) onSearchStock,
    required TResult Function() onResetStatus,
    required TResult Function() onLoad,
    required TResult Function(Completer<void> completer) onLoadAndWait,
  }) {
    return onLoadAndWait(completer);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Stock? stock)? onAddStock,
    TResult? Function(Stock? stock)? onEditStock,
    TResult? Function(String query)? onSearchStock,
    TResult? Function()? onResetStatus,
    TResult? Function()? onLoad,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
  }) {
    return onLoadAndWait?.call(completer);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Stock? stock)? onAddStock,
    TResult Function(Stock? stock)? onEditStock,
    TResult Function(String query)? onSearchStock,
    TResult Function()? onResetStatus,
    TResult Function()? onLoad,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onLoadAndWait != null) {
      return onLoadAndWait(completer);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddStock value) onAddStock,
    required TResult Function(_OnEditStock value) onEditStock,
    required TResult Function(_OnSearchStock value) onSearchStock,
    required TResult Function(_OnResetStatus value) onResetStatus,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
  }) {
    return onLoadAndWait(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddStock value)? onAddStock,
    TResult? Function(_OnEditStock value)? onEditStock,
    TResult? Function(_OnSearchStock value)? onSearchStock,
    TResult? Function(_OnResetStatus value)? onResetStatus,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
  }) {
    return onLoadAndWait?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddStock value)? onAddStock,
    TResult Function(_OnEditStock value)? onEditStock,
    TResult Function(_OnSearchStock value)? onSearchStock,
    TResult Function(_OnResetStatus value)? onResetStatus,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    required TResult orElse(),
  }) {
    if (onLoadAndWait != null) {
      return onLoadAndWait(this);
    }
    return orElse();
  }
}

abstract class _OnLoadAndWait implements StockEvent {
  const factory _OnLoadAndWait({required final Completer<void> completer}) =
      _$OnLoadAndWaitImpl;

  Completer<void> get completer;

  /// Create a copy of StockEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnLoadAndWaitImplCopyWith<_$OnLoadAndWaitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$StockState {
  Stock? get stock => throw _privateConstructorUsedError;
  List<Stock> get stocks => throw _privateConstructorUsedError;
  List<Stock> get searchedStocks => throw _privateConstructorUsedError;
  StatusNow get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Create a copy of StockState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StockStateCopyWith<StockState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockStateCopyWith<$Res> {
  factory $StockStateCopyWith(
    StockState value,
    $Res Function(StockState) then,
  ) = _$StockStateCopyWithImpl<$Res, StockState>;
  @useResult
  $Res call({
    Stock? stock,
    List<Stock> stocks,
    List<Stock> searchedStocks,
    StatusNow status,
    String message,
  });

  $StockCopyWith<$Res>? get stock;
}

/// @nodoc
class _$StockStateCopyWithImpl<$Res, $Val extends StockState>
    implements $StockStateCopyWith<$Res> {
  _$StockStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StockState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stock = freezed,
    Object? stocks = null,
    Object? searchedStocks = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _value.copyWith(
            stock: freezed == stock
                ? _value.stock
                : stock // ignore: cast_nullable_to_non_nullable
                      as Stock?,
            stocks: null == stocks
                ? _value.stocks
                : stocks // ignore: cast_nullable_to_non_nullable
                      as List<Stock>,
            searchedStocks: null == searchedStocks
                ? _value.searchedStocks
                : searchedStocks // ignore: cast_nullable_to_non_nullable
                      as List<Stock>,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as StatusNow,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of StockState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCopyWith<$Res>? get stock {
    if (_value.stock == null) {
      return null;
    }

    return $StockCopyWith<$Res>(_value.stock!, (value) {
      return _then(_value.copyWith(stock: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StockStateImplCopyWith<$Res>
    implements $StockStateCopyWith<$Res> {
  factory _$$StockStateImplCopyWith(
    _$StockStateImpl value,
    $Res Function(_$StockStateImpl) then,
  ) = __$$StockStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Stock? stock,
    List<Stock> stocks,
    List<Stock> searchedStocks,
    StatusNow status,
    String message,
  });

  @override
  $StockCopyWith<$Res>? get stock;
}

/// @nodoc
class __$$StockStateImplCopyWithImpl<$Res>
    extends _$StockStateCopyWithImpl<$Res, _$StockStateImpl>
    implements _$$StockStateImplCopyWith<$Res> {
  __$$StockStateImplCopyWithImpl(
    _$StockStateImpl _value,
    $Res Function(_$StockStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stock = freezed,
    Object? stocks = null,
    Object? searchedStocks = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _$StockStateImpl(
        stock: freezed == stock
            ? _value.stock
            : stock // ignore: cast_nullable_to_non_nullable
                  as Stock?,
        stocks: null == stocks
            ? _value._stocks
            : stocks // ignore: cast_nullable_to_non_nullable
                  as List<Stock>,
        searchedStocks: null == searchedStocks
            ? _value._searchedStocks
            : searchedStocks // ignore: cast_nullable_to_non_nullable
                  as List<Stock>,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as StatusNow,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$StockStateImpl with DiagnosticableTreeMixin implements _StockState {
  const _$StockStateImpl({
    this.stock = null,
    final List<Stock> stocks = const [],
    final List<Stock> searchedStocks = const [],
    this.status = StatusNow.initial,
    this.message = '',
  }) : _stocks = stocks,
       _searchedStocks = searchedStocks;

  @override
  @JsonKey()
  final Stock? stock;
  final List<Stock> _stocks;
  @override
  @JsonKey()
  List<Stock> get stocks {
    if (_stocks is EqualUnmodifiableListView) return _stocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stocks);
  }

  final List<Stock> _searchedStocks;
  @override
  @JsonKey()
  List<Stock> get searchedStocks {
    if (_searchedStocks is EqualUnmodifiableListView) return _searchedStocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchedStocks);
  }

  @override
  @JsonKey()
  final StatusNow status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StockState(stock: $stock, stocks: $stocks, searchedStocks: $searchedStocks, status: $status, message: $message)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StockState'))
      ..add(DiagnosticsProperty('stock', stock))
      ..add(DiagnosticsProperty('stocks', stocks))
      ..add(DiagnosticsProperty('searchedStocks', searchedStocks))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('message', message));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockStateImpl &&
            (identical(other.stock, stock) || other.stock == stock) &&
            const DeepCollectionEquality().equals(other._stocks, _stocks) &&
            const DeepCollectionEquality().equals(
              other._searchedStocks,
              _searchedStocks,
            ) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    stock,
    const DeepCollectionEquality().hash(_stocks),
    const DeepCollectionEquality().hash(_searchedStocks),
    status,
    message,
  );

  /// Create a copy of StockState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StockStateImplCopyWith<_$StockStateImpl> get copyWith =>
      __$$StockStateImplCopyWithImpl<_$StockStateImpl>(this, _$identity);
}

abstract class _StockState implements StockState {
  const factory _StockState({
    final Stock? stock,
    final List<Stock> stocks,
    final List<Stock> searchedStocks,
    final StatusNow status,
    final String message,
  }) = _$StockStateImpl;

  @override
  Stock? get stock;
  @override
  List<Stock> get stocks;
  @override
  List<Stock> get searchedStocks;
  @override
  StatusNow get status;
  @override
  String get message;

  /// Create a copy of StockState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StockStateImplCopyWith<_$StockStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
