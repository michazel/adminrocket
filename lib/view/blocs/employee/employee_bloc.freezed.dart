// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$EmployeeEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query, List<User> users) onSearchUser,
    required TResult Function(User? selectedUser) onSelectedUserChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query, List<User> users)? onSearchUser,
    TResult? Function(User? selectedUser)? onSelectedUserChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query, List<User> users)? onSearchUser,
    TResult Function(User? selectedUser)? onSelectedUserChange,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnSelectedUserChange value) onSelectedUserChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnSelectedUserChange value)? onSelectedUserChange,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnSelectedUserChange value)? onSelectedUserChange,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeEventCopyWith<$Res> {
  factory $EmployeeEventCopyWith(
    EmployeeEvent value,
    $Res Function(EmployeeEvent) then,
  ) = _$EmployeeEventCopyWithImpl<$Res, EmployeeEvent>;
}

/// @nodoc
class _$EmployeeEventCopyWithImpl<$Res, $Val extends EmployeeEvent>
    implements $EmployeeEventCopyWith<$Res> {
  _$EmployeeEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$OnSearchUserImplCopyWith<$Res> {
  factory _$$OnSearchUserImplCopyWith(
    _$OnSearchUserImpl value,
    $Res Function(_$OnSearchUserImpl) then,
  ) = __$$OnSearchUserImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query, List<User> users});
}

/// @nodoc
class __$$OnSearchUserImplCopyWithImpl<$Res>
    extends _$EmployeeEventCopyWithImpl<$Res, _$OnSearchUserImpl>
    implements _$$OnSearchUserImplCopyWith<$Res> {
  __$$OnSearchUserImplCopyWithImpl(
    _$OnSearchUserImpl _value,
    $Res Function(_$OnSearchUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? query = null, Object? users = null}) {
    return _then(
      _$OnSearchUserImpl(
        query: null == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String,
        users: null == users
            ? _value._users
            : users // ignore: cast_nullable_to_non_nullable
                  as List<User>,
      ),
    );
  }
}

/// @nodoc

class _$OnSearchUserImpl implements _OnSearchUser {
  const _$OnSearchUserImpl({
    required this.query,
    required final List<User> users,
  }) : _users = users;

  @override
  final String query;
  final List<User> _users;
  @override
  List<User> get users {
    if (_users is EqualUnmodifiableListView) return _users;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_users);
  }

  @override
  String toString() {
    return 'EmployeeEvent.onSearchUser(query: $query, users: $users)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSearchUserImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other._users, _users));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    query,
    const DeepCollectionEquality().hash(_users),
  );

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSearchUserImplCopyWith<_$OnSearchUserImpl> get copyWith =>
      __$$OnSearchUserImplCopyWithImpl<_$OnSearchUserImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query, List<User> users) onSearchUser,
    required TResult Function(User? selectedUser) onSelectedUserChange,
  }) {
    return onSearchUser(query, users);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query, List<User> users)? onSearchUser,
    TResult? Function(User? selectedUser)? onSelectedUserChange,
  }) {
    return onSearchUser?.call(query, users);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query, List<User> users)? onSearchUser,
    TResult Function(User? selectedUser)? onSelectedUserChange,
    required TResult orElse(),
  }) {
    if (onSearchUser != null) {
      return onSearchUser(query, users);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnSelectedUserChange value) onSelectedUserChange,
  }) {
    return onSearchUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnSelectedUserChange value)? onSelectedUserChange,
  }) {
    return onSearchUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnSelectedUserChange value)? onSelectedUserChange,
    required TResult orElse(),
  }) {
    if (onSearchUser != null) {
      return onSearchUser(this);
    }
    return orElse();
  }
}

abstract class _OnSearchUser implements EmployeeEvent {
  const factory _OnSearchUser({
    required final String query,
    required final List<User> users,
  }) = _$OnSearchUserImpl;

  String get query;
  List<User> get users;

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSearchUserImplCopyWith<_$OnSearchUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSelectedUserChangeImplCopyWith<$Res> {
  factory _$$OnSelectedUserChangeImplCopyWith(
    _$OnSelectedUserChangeImpl value,
    $Res Function(_$OnSelectedUserChangeImpl) then,
  ) = __$$OnSelectedUserChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({User? selectedUser});

  $UserCopyWith<$Res>? get selectedUser;
}

/// @nodoc
class __$$OnSelectedUserChangeImplCopyWithImpl<$Res>
    extends _$EmployeeEventCopyWithImpl<$Res, _$OnSelectedUserChangeImpl>
    implements _$$OnSelectedUserChangeImplCopyWith<$Res> {
  __$$OnSelectedUserChangeImplCopyWithImpl(
    _$OnSelectedUserChangeImpl _value,
    $Res Function(_$OnSelectedUserChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? selectedUser = freezed}) {
    return _then(
      _$OnSelectedUserChangeImpl(
        selectedUser: freezed == selectedUser
            ? _value.selectedUser
            : selectedUser // ignore: cast_nullable_to_non_nullable
                  as User?,
      ),
    );
  }

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get selectedUser {
    if (_value.selectedUser == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.selectedUser!, (value) {
      return _then(_value.copyWith(selectedUser: value));
    });
  }
}

/// @nodoc

class _$OnSelectedUserChangeImpl implements _OnSelectedUserChange {
  const _$OnSelectedUserChangeImpl({this.selectedUser});

  @override
  final User? selectedUser;

  @override
  String toString() {
    return 'EmployeeEvent.onSelectedUserChange(selectedUser: $selectedUser)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSelectedUserChangeImpl &&
            (identical(other.selectedUser, selectedUser) ||
                other.selectedUser == selectedUser));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedUser);

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSelectedUserChangeImplCopyWith<_$OnSelectedUserChangeImpl>
  get copyWith =>
      __$$OnSelectedUserChangeImplCopyWithImpl<_$OnSelectedUserChangeImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String query, List<User> users) onSearchUser,
    required TResult Function(User? selectedUser) onSelectedUserChange,
  }) {
    return onSelectedUserChange(selectedUser);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String query, List<User> users)? onSearchUser,
    TResult? Function(User? selectedUser)? onSelectedUserChange,
  }) {
    return onSelectedUserChange?.call(selectedUser);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String query, List<User> users)? onSearchUser,
    TResult Function(User? selectedUser)? onSelectedUserChange,
    required TResult orElse(),
  }) {
    if (onSelectedUserChange != null) {
      return onSelectedUserChange(selectedUser);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnSearchUser value) onSearchUser,
    required TResult Function(_OnSelectedUserChange value) onSelectedUserChange,
  }) {
    return onSelectedUserChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnSearchUser value)? onSearchUser,
    TResult? Function(_OnSelectedUserChange value)? onSelectedUserChange,
  }) {
    return onSelectedUserChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnSearchUser value)? onSearchUser,
    TResult Function(_OnSelectedUserChange value)? onSelectedUserChange,
    required TResult orElse(),
  }) {
    if (onSelectedUserChange != null) {
      return onSelectedUserChange(this);
    }
    return orElse();
  }
}

abstract class _OnSelectedUserChange implements EmployeeEvent {
  const factory _OnSelectedUserChange({final User? selectedUser}) =
      _$OnSelectedUserChangeImpl;

  User? get selectedUser;

  /// Create a copy of EmployeeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSelectedUserChangeImplCopyWith<_$OnSelectedUserChangeImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EmployeeState {
  List<User> get searchedUsers => throw _privateConstructorUsedError;
  User? get selectedUser => throw _privateConstructorUsedError;
  StatusNow get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Create a copy of EmployeeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeeStateCopyWith<EmployeeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeStateCopyWith<$Res> {
  factory $EmployeeStateCopyWith(
    EmployeeState value,
    $Res Function(EmployeeState) then,
  ) = _$EmployeeStateCopyWithImpl<$Res, EmployeeState>;
  @useResult
  $Res call({
    List<User> searchedUsers,
    User? selectedUser,
    StatusNow status,
    String message,
  });

  $UserCopyWith<$Res>? get selectedUser;
}

/// @nodoc
class _$EmployeeStateCopyWithImpl<$Res, $Val extends EmployeeState>
    implements $EmployeeStateCopyWith<$Res> {
  _$EmployeeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchedUsers = null,
    Object? selectedUser = freezed,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _value.copyWith(
            searchedUsers: null == searchedUsers
                ? _value.searchedUsers
                : searchedUsers // ignore: cast_nullable_to_non_nullable
                      as List<User>,
            selectedUser: freezed == selectedUser
                ? _value.selectedUser
                : selectedUser // ignore: cast_nullable_to_non_nullable
                      as User?,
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

  /// Create a copy of EmployeeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get selectedUser {
    if (_value.selectedUser == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.selectedUser!, (value) {
      return _then(_value.copyWith(selectedUser: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EmployeeStateImplCopyWith<$Res>
    implements $EmployeeStateCopyWith<$Res> {
  factory _$$EmployeeStateImplCopyWith(
    _$EmployeeStateImpl value,
    $Res Function(_$EmployeeStateImpl) then,
  ) = __$$EmployeeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<User> searchedUsers,
    User? selectedUser,
    StatusNow status,
    String message,
  });

  @override
  $UserCopyWith<$Res>? get selectedUser;
}

/// @nodoc
class __$$EmployeeStateImplCopyWithImpl<$Res>
    extends _$EmployeeStateCopyWithImpl<$Res, _$EmployeeStateImpl>
    implements _$$EmployeeStateImplCopyWith<$Res> {
  __$$EmployeeStateImplCopyWithImpl(
    _$EmployeeStateImpl _value,
    $Res Function(_$EmployeeStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchedUsers = null,
    Object? selectedUser = freezed,
    Object? status = null,
    Object? message = null,
  }) {
    return _then(
      _$EmployeeStateImpl(
        searchedUsers: null == searchedUsers
            ? _value._searchedUsers
            : searchedUsers // ignore: cast_nullable_to_non_nullable
                  as List<User>,
        selectedUser: freezed == selectedUser
            ? _value.selectedUser
            : selectedUser // ignore: cast_nullable_to_non_nullable
                  as User?,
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

class _$EmployeeStateImpl implements _EmployeeState {
  const _$EmployeeStateImpl({
    final List<User> searchedUsers = const [],
    this.selectedUser = null,
    this.status = StatusNow.initial,
    this.message = '',
  }) : _searchedUsers = searchedUsers;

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
  final User? selectedUser;
  @override
  @JsonKey()
  final StatusNow status;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'EmployeeState(searchedUsers: $searchedUsers, selectedUser: $selectedUser, status: $status, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeStateImpl &&
            const DeepCollectionEquality().equals(
              other._searchedUsers,
              _searchedUsers,
            ) &&
            (identical(other.selectedUser, selectedUser) ||
                other.selectedUser == selectedUser) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_searchedUsers),
    selectedUser,
    status,
    message,
  );

  /// Create a copy of EmployeeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeStateImplCopyWith<_$EmployeeStateImpl> get copyWith =>
      __$$EmployeeStateImplCopyWithImpl<_$EmployeeStateImpl>(this, _$identity);
}

abstract class _EmployeeState implements EmployeeState {
  const factory _EmployeeState({
    final List<User> searchedUsers,
    final User? selectedUser,
    final StatusNow status,
    final String message,
  }) = _$EmployeeStateImpl;

  @override
  List<User> get searchedUsers;
  @override
  User? get selectedUser;
  @override
  StatusNow get status;
  @override
  String get message;

  /// Create a copy of EmployeeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeeStateImplCopyWith<_$EmployeeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
