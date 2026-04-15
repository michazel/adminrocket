// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'getter_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$GetterEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetterEventCopyWith<$Res> {
  factory $GetterEventCopyWith(
    GetterEvent value,
    $Res Function(GetterEvent) then,
  ) = _$GetterEventCopyWithImpl<$Res, GetterEvent>;
}

/// @nodoc
class _$GetterEventCopyWithImpl<$Res, $Val extends GetterEvent>
    implements $GetterEventCopyWith<$Res> {
  _$GetterEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$OnAddProfileImplCopyWith<$Res> {
  factory _$$OnAddProfileImplCopyWith(
    _$OnAddProfileImpl value,
    $Res Function(_$OnAddProfileImpl) then,
  ) = __$$OnAddProfileImplCopyWithImpl<$Res>;
  @useResult
  $Res call({User? user});

  $UserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$OnAddProfileImplCopyWithImpl<$Res>
    extends _$GetterEventCopyWithImpl<$Res, _$OnAddProfileImpl>
    implements _$$OnAddProfileImplCopyWith<$Res> {
  __$$OnAddProfileImplCopyWithImpl(
    _$OnAddProfileImpl _value,
    $Res Function(_$OnAddProfileImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? user = freezed}) {
    return _then(
      _$OnAddProfileImpl(
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
      ),
    );
  }

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$OnAddProfileImpl implements _OnAddProfile {
  const _$OnAddProfileImpl({this.user});

  @override
  final User? user;

  @override
  String toString() {
    return 'GetterEvent.onAddProfile(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnAddProfileImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnAddProfileImplCopyWith<_$OnAddProfileImpl> get copyWith =>
      __$$OnAddProfileImplCopyWithImpl<_$OnAddProfileImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) {
    return onAddProfile(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) {
    return onAddProfile?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
    required TResult orElse(),
  }) {
    if (onAddProfile != null) {
      return onAddProfile(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) {
    return onAddProfile(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) {
    return onAddProfile?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) {
    if (onAddProfile != null) {
      return onAddProfile(this);
    }
    return orElse();
  }
}

abstract class _OnAddProfile implements GetterEvent {
  const factory _OnAddProfile({final User? user}) = _$OnAddProfileImpl;

  User? get user;

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnAddProfileImplCopyWith<_$OnAddProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnEditPointImplCopyWith<$Res> {
  factory _$$OnEditPointImplCopyWith(
    _$OnEditPointImpl value,
    $Res Function(_$OnEditPointImpl) then,
  ) = __$$OnEditPointImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? point, User? user});

  $UserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$OnEditPointImplCopyWithImpl<$Res>
    extends _$GetterEventCopyWithImpl<$Res, _$OnEditPointImpl>
    implements _$$OnEditPointImplCopyWith<$Res> {
  __$$OnEditPointImplCopyWithImpl(
    _$OnEditPointImpl _value,
    $Res Function(_$OnEditPointImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? point = freezed, Object? user = freezed}) {
    return _then(
      _$OnEditPointImpl(
        point: freezed == point
            ? _value.point
            : point // ignore: cast_nullable_to_non_nullable
                  as int?,
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
      ),
    );
  }

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$OnEditPointImpl implements _OnEditPoint {
  const _$OnEditPointImpl({this.point, this.user});

  @override
  final int? point;
  @override
  final User? user;

  @override
  String toString() {
    return 'GetterEvent.onEditPoint(point: $point, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnEditPointImpl &&
            (identical(other.point, point) || other.point == point) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, point, user);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnEditPointImplCopyWith<_$OnEditPointImpl> get copyWith =>
      __$$OnEditPointImplCopyWithImpl<_$OnEditPointImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) {
    return onEditPoint(point, user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) {
    return onEditPoint?.call(point, user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
    required TResult orElse(),
  }) {
    if (onEditPoint != null) {
      return onEditPoint(point, user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) {
    return onEditPoint(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) {
    return onEditPoint?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) {
    if (onEditPoint != null) {
      return onEditPoint(this);
    }
    return orElse();
  }
}

abstract class _OnEditPoint implements GetterEvent {
  const factory _OnEditPoint({final int? point, final User? user}) =
      _$OnEditPointImpl;

  int? get point;
  User? get user;

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnEditPointImplCopyWith<_$OnEditPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSearchUserImplCopyWith<$Res> {
  factory _$$OnSearchUserImplCopyWith(
    _$OnSearchUserImpl value,
    $Res Function(_$OnSearchUserImpl) then,
  ) = __$$OnSearchUserImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$$OnSearchUserImplCopyWithImpl<$Res>
    extends _$GetterEventCopyWithImpl<$Res, _$OnSearchUserImpl>
    implements _$$OnSearchUserImplCopyWith<$Res> {
  __$$OnSearchUserImplCopyWithImpl(
    _$OnSearchUserImpl _value,
    $Res Function(_$OnSearchUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? query = null}) {
    return _then(
      _$OnSearchUserImpl(
        query: null == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$OnSearchUserImpl implements _OnSearchUser {
  const _$OnSearchUserImpl({required this.query});

  @override
  final String query;

  @override
  String toString() {
    return 'GetterEvent.onSearchUser(query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSearchUserImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSearchUserImplCopyWith<_$OnSearchUserImpl> get copyWith =>
      __$$OnSearchUserImplCopyWithImpl<_$OnSearchUserImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) {
    return onSearchUser(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) {
    return onSearchUser?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
    required TResult orElse(),
  }) {
    if (onSearchUser != null) {
      return onSearchUser(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) {
    return onSearchUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) {
    return onSearchUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) {
    if (onSearchUser != null) {
      return onSearchUser(this);
    }
    return orElse();
  }
}

abstract class _OnSearchUser implements GetterEvent {
  const factory _OnSearchUser({required final String query}) =
      _$OnSearchUserImpl;

  String get query;

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSearchUserImplCopyWith<_$OnSearchUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnEditRoleUserImplCopyWith<$Res> {
  factory _$$OnEditRoleUserImplCopyWith(
    _$OnEditRoleUserImpl value,
    $Res Function(_$OnEditRoleUserImpl) then,
  ) = __$$OnEditRoleUserImplCopyWithImpl<$Res>;
  @useResult
  $Res call({User? user});

  $UserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$OnEditRoleUserImplCopyWithImpl<$Res>
    extends _$GetterEventCopyWithImpl<$Res, _$OnEditRoleUserImpl>
    implements _$$OnEditRoleUserImplCopyWith<$Res> {
  __$$OnEditRoleUserImplCopyWithImpl(
    _$OnEditRoleUserImpl _value,
    $Res Function(_$OnEditRoleUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? user = freezed}) {
    return _then(
      _$OnEditRoleUserImpl(
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
      ),
    );
  }

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value));
    });
  }
}

/// @nodoc

class _$OnEditRoleUserImpl implements _OnEditRoleUser {
  const _$OnEditRoleUserImpl({this.user});

  @override
  final User? user;

  @override
  String toString() {
    return 'GetterEvent.onEditRoleUser(user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnEditRoleUserImpl &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(runtimeType, user);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnEditRoleUserImplCopyWith<_$OnEditRoleUserImpl> get copyWith =>
      __$$OnEditRoleUserImplCopyWithImpl<_$OnEditRoleUserImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) {
    return onEditRoleUser(user);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) {
    return onEditRoleUser?.call(user);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
    required TResult orElse(),
  }) {
    if (onEditRoleUser != null) {
      return onEditRoleUser(user);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) {
    return onEditRoleUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) {
    return onEditRoleUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) {
    if (onEditRoleUser != null) {
      return onEditRoleUser(this);
    }
    return orElse();
  }
}

abstract class _OnEditRoleUser implements GetterEvent {
  const factory _OnEditRoleUser({final User? user}) = _$OnEditRoleUserImpl;

  User? get user;

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnEditRoleUserImplCopyWith<_$OnEditRoleUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
    extends _$GetterEventCopyWithImpl<$Res, _$OnLoadAndWaitImpl>
    implements _$$OnLoadAndWaitImplCopyWith<$Res> {
  __$$OnLoadAndWaitImplCopyWithImpl(
    _$OnLoadAndWaitImpl _value,
    $Res Function(_$OnLoadAndWaitImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterEvent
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

class _$OnLoadAndWaitImpl implements _OnLoadAndWait {
  const _$OnLoadAndWaitImpl({required this.completer});

  @override
  final Completer<void> completer;

  @override
  String toString() {
    return 'GetterEvent.onLoadAndWait(completer: $completer)';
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

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnLoadAndWaitImplCopyWith<_$OnLoadAndWaitImpl> get copyWith =>
      __$$OnLoadAndWaitImplCopyWithImpl<_$OnLoadAndWaitImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) {
    return onLoadAndWait(completer);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) {
    return onLoadAndWait?.call(completer);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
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
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) {
    return onLoadAndWait(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) {
    return onLoadAndWait?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) {
    if (onLoadAndWait != null) {
      return onLoadAndWait(this);
    }
    return orElse();
  }
}

abstract class _OnLoadAndWait implements GetterEvent {
  const factory _OnLoadAndWait({required final Completer<void> completer}) =
      _$OnLoadAndWaitImpl;

  Completer<void> get completer;

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnLoadAndWaitImplCopyWith<_$OnLoadAndWaitImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
    extends _$GetterEventCopyWithImpl<$Res, _$OnLoadImpl>
    implements _$$OnLoadImplCopyWith<$Res> {
  __$$OnLoadImplCopyWithImpl(
    _$OnLoadImpl _value,
    $Res Function(_$OnLoadImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$OnLoadImpl implements _OnLoad {
  const _$OnLoadImpl();

  @override
  String toString() {
    return 'GetterEvent.onLoad()';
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
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) {
    return onLoad();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) {
    return onLoad?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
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
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) {
    return onLoad(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) {
    return onLoad?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) {
    if (onLoad != null) {
      return onLoad(this);
    }
    return orElse();
  }
}

abstract class _OnLoad implements GetterEvent {
  const factory _OnLoad() = _$OnLoadImpl;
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
    extends _$GetterEventCopyWithImpl<$Res, _$OnResetStatusImpl>
    implements _$$OnResetStatusImplCopyWith<$Res> {
  __$$OnResetStatusImplCopyWithImpl(
    _$OnResetStatusImpl _value,
    $Res Function(_$OnResetStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$OnResetStatusImpl implements _OnResetStatus {
  const _$OnResetStatusImpl();

  @override
  String toString() {
    return 'GetterEvent.onResetStatus()';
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
    required TResult Function(User? user) onAddProfile,
    required TResult Function(int? point, User? user) onEditPoint,
    required TResult Function(String query) onSearchUser,
    required TResult Function(User? user) onEditRoleUser,
    required TResult Function(Completer<void> completer) onLoadAndWait,
    required TResult Function() onLoad,
    required TResult Function() onResetStatus,
  }) {
    return onResetStatus();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(User? user)? onAddProfile,
    TResult? Function(int? point, User? user)? onEditPoint,
    TResult? Function(String query)? onSearchUser,
    TResult? Function(User? user)? onEditRoleUser,
    TResult? Function(Completer<void> completer)? onLoadAndWait,
    TResult? Function()? onLoad,
    TResult? Function()? onResetStatus,
  }) {
    return onResetStatus?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(User? user)? onAddProfile,
    TResult Function(int? point, User? user)? onEditPoint,
    TResult Function(String query)? onSearchUser,
    TResult Function(User? user)? onEditRoleUser,
    TResult Function(Completer<void> completer)? onLoadAndWait,
    TResult Function()? onLoad,
    TResult Function()? onResetStatus,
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
    required TResult Function(_OnAddProfile value) onAddProfile,
    required TResult Function(_OnEditPoint value) onEditPoint,
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnEditRoleUser value) onEditRoleUser,
    required TResult Function(_OnLoadAndWait value) onLoadAndWait,
    required TResult Function(_OnLoad value) onLoad,
    required TResult Function(_OnResetStatus value) onResetStatus,
  }) {
    return onResetStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnAddProfile value)? onAddProfile,
    TResult? Function(_OnEditPoint value)? onEditPoint,
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult? Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult? Function(_OnLoad value)? onLoad,
    TResult? Function(_OnResetStatus value)? onResetStatus,
  }) {
    return onResetStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnAddProfile value)? onAddProfile,
    TResult Function(_OnEditPoint value)? onEditPoint,
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnEditRoleUser value)? onEditRoleUser,
    TResult Function(_OnLoadAndWait value)? onLoadAndWait,
    TResult Function(_OnLoad value)? onLoad,
    TResult Function(_OnResetStatus value)? onResetStatus,
    required TResult orElse(),
  }) {
    if (onResetStatus != null) {
      return onResetStatus(this);
    }
    return orElse();
  }
}

abstract class _OnResetStatus implements GetterEvent {
  const factory _OnResetStatus() = _$OnResetStatusImpl;
}

/// @nodoc
mixin _$GetterState {
  List<User> get users => throw _privateConstructorUsedError;
  List<User> get searchedUsers => throw _privateConstructorUsedError;
  StatusNow get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Create a copy of GetterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetterStateCopyWith<GetterState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetterStateCopyWith<$Res> {
  factory $GetterStateCopyWith(
    GetterState value,
    $Res Function(GetterState) then,
  ) = _$GetterStateCopyWithImpl<$Res, GetterState>;
  @useResult
  $Res call({
    List<User> users,
    List<User> searchedUsers,
    StatusNow status,
    String message,
  });
}

/// @nodoc
class _$GetterStateCopyWithImpl<$Res, $Val extends GetterState>
    implements $GetterStateCopyWith<$Res> {
  _$GetterStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? users = null,
    Object? searchedUsers = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _value.copyWith(
            users: null == users
                ? _value.users
                : users // ignore: cast_nullable_to_non_nullable
                      as List<User>,
            searchedUsers: null == searchedUsers
                ? _value.searchedUsers
                : searchedUsers // ignore: cast_nullable_to_non_nullable
                      as List<User>,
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
}

/// @nodoc
abstract class _$$GetterStateImplCopyWith<$Res>
    implements $GetterStateCopyWith<$Res> {
  factory _$$GetterStateImplCopyWith(
    _$GetterStateImpl value,
    $Res Function(_$GetterStateImpl) then,
  ) = __$$GetterStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<User> users,
    List<User> searchedUsers,
    StatusNow status,
    String message,
  });
}

/// @nodoc
class __$$GetterStateImplCopyWithImpl<$Res>
    extends _$GetterStateCopyWithImpl<$Res, _$GetterStateImpl>
    implements _$$GetterStateImplCopyWith<$Res> {
  __$$GetterStateImplCopyWithImpl(
    _$GetterStateImpl _value,
    $Res Function(_$GetterStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GetterState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? users = null,
    Object? searchedUsers = null,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _$GetterStateImpl(
        users: null == users
            ? _value._users
            : users // ignore: cast_nullable_to_non_nullable
                  as List<User>,
        searchedUsers: null == searchedUsers
            ? _value._searchedUsers
            : searchedUsers // ignore: cast_nullable_to_non_nullable
                  as List<User>,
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

class _$GetterStateImpl implements _GetterState {
  const _$GetterStateImpl({
    final List<User> users = const [],
    final List<User> searchedUsers = const [],
    this.status = StatusNow.initial,
    this.message = '',
  }) : _users = users,
       _searchedUsers = searchedUsers;

  final List<User> _users;
  @override
  @JsonKey()
  List<User> get users {
    if (_users is EqualUnmodifiableListView) return _users;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_users);
  }

  final List<User> _searchedUsers;
  @override
  @JsonKey()
  List<User> get searchedUsers {
    if (_searchedUsers is EqualUnmodifiableListView) return _searchedUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchedUsers);
  }

  @override
  @JsonKey()
  final StatusNow status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'GetterState(users: $users, searchedUsers: $searchedUsers, status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetterStateImpl &&
            const DeepCollectionEquality().equals(other._users, _users) &&
            const DeepCollectionEquality().equals(
              other._searchedUsers,
              _searchedUsers,
            ) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_users),
    const DeepCollectionEquality().hash(_searchedUsers),
    status,
    message,
  );

  /// Create a copy of GetterState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetterStateImplCopyWith<_$GetterStateImpl> get copyWith =>
      __$$GetterStateImplCopyWithImpl<_$GetterStateImpl>(this, _$identity);
}

abstract class _GetterState implements GetterState {
  const factory _GetterState({
    final List<User> users,
    final List<User> searchedUsers,
    final StatusNow status,
    final String message,
  }) = _$GetterStateImpl;

  @override
  List<User> get users;
  @override
  List<User> get searchedUsers;
  @override
  StatusNow get status;
  @override
  String get message;

  /// Create a copy of GetterState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetterStateImplCopyWith<_$GetterStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
