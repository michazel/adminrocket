// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$NotificationEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? id) onNotificationIdsChange,
    required TResult Function(String? userId, String? role) onStarted,
    required TResult Function(List<LocalNotification>? notifications)
    onSelectAll,
    required TResult Function(List<LocalNotification>? notifications) onUpdated,
    required TResult Function() onEditStatus,
    required TResult Function() onClear,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? id)? onNotificationIdsChange,
    TResult? Function(String? userId, String? role)? onStarted,
    TResult? Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult? Function(List<LocalNotification>? notifications)? onUpdated,
    TResult? Function()? onEditStatus,
    TResult? Function()? onClear,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? id)? onNotificationIdsChange,
    TResult Function(String? userId, String? role)? onStarted,
    TResult Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult Function(List<LocalNotification>? notifications)? onUpdated,
    TResult Function()? onEditStatus,
    TResult Function()? onClear,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnNotificationIdsChange value)
    onNotificationIdsChange,
    required TResult Function(_OnStarted value) onStarted,
    required TResult Function(_OnSelectAll value) onSelectAll,
    required TResult Function(_OnUpdated value) onUpdated,
    required TResult Function(_OnEditStatus value) onEditStatus,
    required TResult Function(_OnClear value) onClear,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult? Function(_OnStarted value)? onStarted,
    TResult? Function(_OnSelectAll value)? onSelectAll,
    TResult? Function(_OnUpdated value)? onUpdated,
    TResult? Function(_OnEditStatus value)? onEditStatus,
    TResult? Function(_OnClear value)? onClear,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult Function(_OnStarted value)? onStarted,
    TResult Function(_OnSelectAll value)? onSelectAll,
    TResult Function(_OnUpdated value)? onUpdated,
    TResult Function(_OnEditStatus value)? onEditStatus,
    TResult Function(_OnClear value)? onClear,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationEventCopyWith<$Res> {
  factory $NotificationEventCopyWith(
    NotificationEvent value,
    $Res Function(NotificationEvent) then,
  ) = _$NotificationEventCopyWithImpl<$Res, NotificationEvent>;
}

/// @nodoc
class _$NotificationEventCopyWithImpl<$Res, $Val extends NotificationEvent>
    implements $NotificationEventCopyWith<$Res> {
  _$NotificationEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$OnNotificationIdsChangeImplCopyWith<$Res> {
  factory _$$OnNotificationIdsChangeImplCopyWith(
    _$OnNotificationIdsChangeImpl value,
    $Res Function(_$OnNotificationIdsChangeImpl) then,
  ) = __$$OnNotificationIdsChangeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? id});
}

/// @nodoc
class __$$OnNotificationIdsChangeImplCopyWithImpl<$Res>
    extends _$NotificationEventCopyWithImpl<$Res, _$OnNotificationIdsChangeImpl>
    implements _$$OnNotificationIdsChangeImplCopyWith<$Res> {
  __$$OnNotificationIdsChangeImplCopyWithImpl(
    _$OnNotificationIdsChangeImpl _value,
    $Res Function(_$OnNotificationIdsChangeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = freezed}) {
    return _then(
      _$OnNotificationIdsChangeImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnNotificationIdsChangeImpl
    with DiagnosticableTreeMixin
    implements _OnNotificationIdsChange {
  const _$OnNotificationIdsChangeImpl({this.id});

  @override
  final String? id;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NotificationEvent.onNotificationIdsChange(id: $id)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        DiagnosticsProperty(
          'type',
          'NotificationEvent.onNotificationIdsChange',
        ),
      )
      ..add(DiagnosticsProperty('id', id));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnNotificationIdsChangeImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnNotificationIdsChangeImplCopyWith<_$OnNotificationIdsChangeImpl>
  get copyWith =>
      __$$OnNotificationIdsChangeImplCopyWithImpl<
        _$OnNotificationIdsChangeImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? id) onNotificationIdsChange,
    required TResult Function(String? userId, String? role) onStarted,
    required TResult Function(List<LocalNotification>? notifications)
    onSelectAll,
    required TResult Function(List<LocalNotification>? notifications) onUpdated,
    required TResult Function() onEditStatus,
    required TResult Function() onClear,
  }) {
    return onNotificationIdsChange(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? id)? onNotificationIdsChange,
    TResult? Function(String? userId, String? role)? onStarted,
    TResult? Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult? Function(List<LocalNotification>? notifications)? onUpdated,
    TResult? Function()? onEditStatus,
    TResult? Function()? onClear,
  }) {
    return onNotificationIdsChange?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? id)? onNotificationIdsChange,
    TResult Function(String? userId, String? role)? onStarted,
    TResult Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult Function(List<LocalNotification>? notifications)? onUpdated,
    TResult Function()? onEditStatus,
    TResult Function()? onClear,
    required TResult orElse(),
  }) {
    if (onNotificationIdsChange != null) {
      return onNotificationIdsChange(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnNotificationIdsChange value)
    onNotificationIdsChange,
    required TResult Function(_OnStarted value) onStarted,
    required TResult Function(_OnSelectAll value) onSelectAll,
    required TResult Function(_OnUpdated value) onUpdated,
    required TResult Function(_OnEditStatus value) onEditStatus,
    required TResult Function(_OnClear value) onClear,
  }) {
    return onNotificationIdsChange(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult? Function(_OnStarted value)? onStarted,
    TResult? Function(_OnSelectAll value)? onSelectAll,
    TResult? Function(_OnUpdated value)? onUpdated,
    TResult? Function(_OnEditStatus value)? onEditStatus,
    TResult? Function(_OnClear value)? onClear,
  }) {
    return onNotificationIdsChange?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult Function(_OnStarted value)? onStarted,
    TResult Function(_OnSelectAll value)? onSelectAll,
    TResult Function(_OnUpdated value)? onUpdated,
    TResult Function(_OnEditStatus value)? onEditStatus,
    TResult Function(_OnClear value)? onClear,
    required TResult orElse(),
  }) {
    if (onNotificationIdsChange != null) {
      return onNotificationIdsChange(this);
    }
    return orElse();
  }
}

abstract class _OnNotificationIdsChange implements NotificationEvent {
  const factory _OnNotificationIdsChange({final String? id}) =
      _$OnNotificationIdsChangeImpl;

  String? get id;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnNotificationIdsChangeImplCopyWith<_$OnNotificationIdsChangeImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnStartedImplCopyWith<$Res> {
  factory _$$OnStartedImplCopyWith(
    _$OnStartedImpl value,
    $Res Function(_$OnStartedImpl) then,
  ) = __$$OnStartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? userId, String? role});
}

/// @nodoc
class __$$OnStartedImplCopyWithImpl<$Res>
    extends _$NotificationEventCopyWithImpl<$Res, _$OnStartedImpl>
    implements _$$OnStartedImplCopyWith<$Res> {
  __$$OnStartedImplCopyWithImpl(
    _$OnStartedImpl _value,
    $Res Function(_$OnStartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = freezed, Object? role = freezed}) {
    return _then(
      _$OnStartedImpl(
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        role: freezed == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$OnStartedImpl with DiagnosticableTreeMixin implements _OnStarted {
  const _$OnStartedImpl({this.userId, this.role});

  @override
  final String? userId;
  @override
  final String? role;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NotificationEvent.onStarted(userId: $userId, role: $role)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'NotificationEvent.onStarted'))
      ..add(DiagnosticsProperty('userId', userId))
      ..add(DiagnosticsProperty('role', role));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnStartedImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.role, role) || other.role == role));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, role);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnStartedImplCopyWith<_$OnStartedImpl> get copyWith =>
      __$$OnStartedImplCopyWithImpl<_$OnStartedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? id) onNotificationIdsChange,
    required TResult Function(String? userId, String? role) onStarted,
    required TResult Function(List<LocalNotification>? notifications)
    onSelectAll,
    required TResult Function(List<LocalNotification>? notifications) onUpdated,
    required TResult Function() onEditStatus,
    required TResult Function() onClear,
  }) {
    return onStarted(userId, role);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? id)? onNotificationIdsChange,
    TResult? Function(String? userId, String? role)? onStarted,
    TResult? Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult? Function(List<LocalNotification>? notifications)? onUpdated,
    TResult? Function()? onEditStatus,
    TResult? Function()? onClear,
  }) {
    return onStarted?.call(userId, role);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? id)? onNotificationIdsChange,
    TResult Function(String? userId, String? role)? onStarted,
    TResult Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult Function(List<LocalNotification>? notifications)? onUpdated,
    TResult Function()? onEditStatus,
    TResult Function()? onClear,
    required TResult orElse(),
  }) {
    if (onStarted != null) {
      return onStarted(userId, role);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnNotificationIdsChange value)
    onNotificationIdsChange,
    required TResult Function(_OnStarted value) onStarted,
    required TResult Function(_OnSelectAll value) onSelectAll,
    required TResult Function(_OnUpdated value) onUpdated,
    required TResult Function(_OnEditStatus value) onEditStatus,
    required TResult Function(_OnClear value) onClear,
  }) {
    return onStarted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult? Function(_OnStarted value)? onStarted,
    TResult? Function(_OnSelectAll value)? onSelectAll,
    TResult? Function(_OnUpdated value)? onUpdated,
    TResult? Function(_OnEditStatus value)? onEditStatus,
    TResult? Function(_OnClear value)? onClear,
  }) {
    return onStarted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult Function(_OnStarted value)? onStarted,
    TResult Function(_OnSelectAll value)? onSelectAll,
    TResult Function(_OnUpdated value)? onUpdated,
    TResult Function(_OnEditStatus value)? onEditStatus,
    TResult Function(_OnClear value)? onClear,
    required TResult orElse(),
  }) {
    if (onStarted != null) {
      return onStarted(this);
    }
    return orElse();
  }
}

abstract class _OnStarted implements NotificationEvent {
  const factory _OnStarted({final String? userId, final String? role}) =
      _$OnStartedImpl;

  String? get userId;
  String? get role;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnStartedImplCopyWith<_$OnStartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnSelectAllImplCopyWith<$Res> {
  factory _$$OnSelectAllImplCopyWith(
    _$OnSelectAllImpl value,
    $Res Function(_$OnSelectAllImpl) then,
  ) = __$$OnSelectAllImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<LocalNotification>? notifications});
}

/// @nodoc
class __$$OnSelectAllImplCopyWithImpl<$Res>
    extends _$NotificationEventCopyWithImpl<$Res, _$OnSelectAllImpl>
    implements _$$OnSelectAllImplCopyWith<$Res> {
  __$$OnSelectAllImplCopyWithImpl(
    _$OnSelectAllImpl _value,
    $Res Function(_$OnSelectAllImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? notifications = freezed}) {
    return _then(
      _$OnSelectAllImpl(
        notifications: freezed == notifications
            ? _value._notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as List<LocalNotification>?,
      ),
    );
  }
}

/// @nodoc

class _$OnSelectAllImpl with DiagnosticableTreeMixin implements _OnSelectAll {
  const _$OnSelectAllImpl({final List<LocalNotification>? notifications})
    : _notifications = notifications;

  final List<LocalNotification>? _notifications;
  @override
  List<LocalNotification>? get notifications {
    final value = _notifications;
    if (value == null) return null;
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NotificationEvent.onSelectAll(notifications: $notifications)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'NotificationEvent.onSelectAll'))
      ..add(DiagnosticsProperty('notifications', notifications));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSelectAllImpl &&
            const DeepCollectionEquality().equals(
              other._notifications,
              _notifications,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_notifications),
  );

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSelectAllImplCopyWith<_$OnSelectAllImpl> get copyWith =>
      __$$OnSelectAllImplCopyWithImpl<_$OnSelectAllImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? id) onNotificationIdsChange,
    required TResult Function(String? userId, String? role) onStarted,
    required TResult Function(List<LocalNotification>? notifications)
    onSelectAll,
    required TResult Function(List<LocalNotification>? notifications) onUpdated,
    required TResult Function() onEditStatus,
    required TResult Function() onClear,
  }) {
    return onSelectAll(notifications);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? id)? onNotificationIdsChange,
    TResult? Function(String? userId, String? role)? onStarted,
    TResult? Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult? Function(List<LocalNotification>? notifications)? onUpdated,
    TResult? Function()? onEditStatus,
    TResult? Function()? onClear,
  }) {
    return onSelectAll?.call(notifications);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? id)? onNotificationIdsChange,
    TResult Function(String? userId, String? role)? onStarted,
    TResult Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult Function(List<LocalNotification>? notifications)? onUpdated,
    TResult Function()? onEditStatus,
    TResult Function()? onClear,
    required TResult orElse(),
  }) {
    if (onSelectAll != null) {
      return onSelectAll(notifications);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnNotificationIdsChange value)
    onNotificationIdsChange,
    required TResult Function(_OnStarted value) onStarted,
    required TResult Function(_OnSelectAll value) onSelectAll,
    required TResult Function(_OnUpdated value) onUpdated,
    required TResult Function(_OnEditStatus value) onEditStatus,
    required TResult Function(_OnClear value) onClear,
  }) {
    return onSelectAll(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult? Function(_OnStarted value)? onStarted,
    TResult? Function(_OnSelectAll value)? onSelectAll,
    TResult? Function(_OnUpdated value)? onUpdated,
    TResult? Function(_OnEditStatus value)? onEditStatus,
    TResult? Function(_OnClear value)? onClear,
  }) {
    return onSelectAll?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult Function(_OnStarted value)? onStarted,
    TResult Function(_OnSelectAll value)? onSelectAll,
    TResult Function(_OnUpdated value)? onUpdated,
    TResult Function(_OnEditStatus value)? onEditStatus,
    TResult Function(_OnClear value)? onClear,
    required TResult orElse(),
  }) {
    if (onSelectAll != null) {
      return onSelectAll(this);
    }
    return orElse();
  }
}

abstract class _OnSelectAll implements NotificationEvent {
  const factory _OnSelectAll({final List<LocalNotification>? notifications}) =
      _$OnSelectAllImpl;

  List<LocalNotification>? get notifications;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSelectAllImplCopyWith<_$OnSelectAllImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnUpdatedImplCopyWith<$Res> {
  factory _$$OnUpdatedImplCopyWith(
    _$OnUpdatedImpl value,
    $Res Function(_$OnUpdatedImpl) then,
  ) = __$$OnUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<LocalNotification>? notifications});
}

/// @nodoc
class __$$OnUpdatedImplCopyWithImpl<$Res>
    extends _$NotificationEventCopyWithImpl<$Res, _$OnUpdatedImpl>
    implements _$$OnUpdatedImplCopyWith<$Res> {
  __$$OnUpdatedImplCopyWithImpl(
    _$OnUpdatedImpl _value,
    $Res Function(_$OnUpdatedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? notifications = freezed}) {
    return _then(
      _$OnUpdatedImpl(
        notifications: freezed == notifications
            ? _value._notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as List<LocalNotification>?,
      ),
    );
  }
}

/// @nodoc

class _$OnUpdatedImpl with DiagnosticableTreeMixin implements _OnUpdated {
  const _$OnUpdatedImpl({final List<LocalNotification>? notifications})
    : _notifications = notifications;

  final List<LocalNotification>? _notifications;
  @override
  List<LocalNotification>? get notifications {
    final value = _notifications;
    if (value == null) return null;
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NotificationEvent.onUpdated(notifications: $notifications)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'NotificationEvent.onUpdated'))
      ..add(DiagnosticsProperty('notifications', notifications));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnUpdatedImpl &&
            const DeepCollectionEquality().equals(
              other._notifications,
              _notifications,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_notifications),
  );

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnUpdatedImplCopyWith<_$OnUpdatedImpl> get copyWith =>
      __$$OnUpdatedImplCopyWithImpl<_$OnUpdatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? id) onNotificationIdsChange,
    required TResult Function(String? userId, String? role) onStarted,
    required TResult Function(List<LocalNotification>? notifications)
    onSelectAll,
    required TResult Function(List<LocalNotification>? notifications) onUpdated,
    required TResult Function() onEditStatus,
    required TResult Function() onClear,
  }) {
    return onUpdated(notifications);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? id)? onNotificationIdsChange,
    TResult? Function(String? userId, String? role)? onStarted,
    TResult? Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult? Function(List<LocalNotification>? notifications)? onUpdated,
    TResult? Function()? onEditStatus,
    TResult? Function()? onClear,
  }) {
    return onUpdated?.call(notifications);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? id)? onNotificationIdsChange,
    TResult Function(String? userId, String? role)? onStarted,
    TResult Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult Function(List<LocalNotification>? notifications)? onUpdated,
    TResult Function()? onEditStatus,
    TResult Function()? onClear,
    required TResult orElse(),
  }) {
    if (onUpdated != null) {
      return onUpdated(notifications);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnNotificationIdsChange value)
    onNotificationIdsChange,
    required TResult Function(_OnStarted value) onStarted,
    required TResult Function(_OnSelectAll value) onSelectAll,
    required TResult Function(_OnUpdated value) onUpdated,
    required TResult Function(_OnEditStatus value) onEditStatus,
    required TResult Function(_OnClear value) onClear,
  }) {
    return onUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult? Function(_OnStarted value)? onStarted,
    TResult? Function(_OnSelectAll value)? onSelectAll,
    TResult? Function(_OnUpdated value)? onUpdated,
    TResult? Function(_OnEditStatus value)? onEditStatus,
    TResult? Function(_OnClear value)? onClear,
  }) {
    return onUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult Function(_OnStarted value)? onStarted,
    TResult Function(_OnSelectAll value)? onSelectAll,
    TResult Function(_OnUpdated value)? onUpdated,
    TResult Function(_OnEditStatus value)? onEditStatus,
    TResult Function(_OnClear value)? onClear,
    required TResult orElse(),
  }) {
    if (onUpdated != null) {
      return onUpdated(this);
    }
    return orElse();
  }
}

abstract class _OnUpdated implements NotificationEvent {
  const factory _OnUpdated({final List<LocalNotification>? notifications}) =
      _$OnUpdatedImpl;

  List<LocalNotification>? get notifications;

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnUpdatedImplCopyWith<_$OnUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$OnEditStatusImplCopyWith<$Res> {
  factory _$$OnEditStatusImplCopyWith(
    _$OnEditStatusImpl value,
    $Res Function(_$OnEditStatusImpl) then,
  ) = __$$OnEditStatusImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OnEditStatusImplCopyWithImpl<$Res>
    extends _$NotificationEventCopyWithImpl<$Res, _$OnEditStatusImpl>
    implements _$$OnEditStatusImplCopyWith<$Res> {
  __$$OnEditStatusImplCopyWithImpl(
    _$OnEditStatusImpl _value,
    $Res Function(_$OnEditStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$OnEditStatusImpl with DiagnosticableTreeMixin implements _OnEditStatus {
  const _$OnEditStatusImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NotificationEvent.onEditStatus()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'NotificationEvent.onEditStatus'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OnEditStatusImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? id) onNotificationIdsChange,
    required TResult Function(String? userId, String? role) onStarted,
    required TResult Function(List<LocalNotification>? notifications)
    onSelectAll,
    required TResult Function(List<LocalNotification>? notifications) onUpdated,
    required TResult Function() onEditStatus,
    required TResult Function() onClear,
  }) {
    return onEditStatus();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? id)? onNotificationIdsChange,
    TResult? Function(String? userId, String? role)? onStarted,
    TResult? Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult? Function(List<LocalNotification>? notifications)? onUpdated,
    TResult? Function()? onEditStatus,
    TResult? Function()? onClear,
  }) {
    return onEditStatus?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? id)? onNotificationIdsChange,
    TResult Function(String? userId, String? role)? onStarted,
    TResult Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult Function(List<LocalNotification>? notifications)? onUpdated,
    TResult Function()? onEditStatus,
    TResult Function()? onClear,
    required TResult orElse(),
  }) {
    if (onEditStatus != null) {
      return onEditStatus();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnNotificationIdsChange value)
    onNotificationIdsChange,
    required TResult Function(_OnStarted value) onStarted,
    required TResult Function(_OnSelectAll value) onSelectAll,
    required TResult Function(_OnUpdated value) onUpdated,
    required TResult Function(_OnEditStatus value) onEditStatus,
    required TResult Function(_OnClear value) onClear,
  }) {
    return onEditStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult? Function(_OnStarted value)? onStarted,
    TResult? Function(_OnSelectAll value)? onSelectAll,
    TResult? Function(_OnUpdated value)? onUpdated,
    TResult? Function(_OnEditStatus value)? onEditStatus,
    TResult? Function(_OnClear value)? onClear,
  }) {
    return onEditStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult Function(_OnStarted value)? onStarted,
    TResult Function(_OnSelectAll value)? onSelectAll,
    TResult Function(_OnUpdated value)? onUpdated,
    TResult Function(_OnEditStatus value)? onEditStatus,
    TResult Function(_OnClear value)? onClear,
    required TResult orElse(),
  }) {
    if (onEditStatus != null) {
      return onEditStatus(this);
    }
    return orElse();
  }
}

abstract class _OnEditStatus implements NotificationEvent {
  const factory _OnEditStatus() = _$OnEditStatusImpl;
}

/// @nodoc
abstract class _$$OnClearImplCopyWith<$Res> {
  factory _$$OnClearImplCopyWith(
    _$OnClearImpl value,
    $Res Function(_$OnClearImpl) then,
  ) = __$$OnClearImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$OnClearImplCopyWithImpl<$Res>
    extends _$NotificationEventCopyWithImpl<$Res, _$OnClearImpl>
    implements _$$OnClearImplCopyWith<$Res> {
  __$$OnClearImplCopyWithImpl(
    _$OnClearImpl _value,
    $Res Function(_$OnClearImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$OnClearImpl with DiagnosticableTreeMixin implements _OnClear {
  const _$OnClearImpl();

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NotificationEvent.onClear()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties..add(DiagnosticsProperty('type', 'NotificationEvent.onClear'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$OnClearImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? id) onNotificationIdsChange,
    required TResult Function(String? userId, String? role) onStarted,
    required TResult Function(List<LocalNotification>? notifications)
    onSelectAll,
    required TResult Function(List<LocalNotification>? notifications) onUpdated,
    required TResult Function() onEditStatus,
    required TResult Function() onClear,
  }) {
    return onClear();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? id)? onNotificationIdsChange,
    TResult? Function(String? userId, String? role)? onStarted,
    TResult? Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult? Function(List<LocalNotification>? notifications)? onUpdated,
    TResult? Function()? onEditStatus,
    TResult? Function()? onClear,
  }) {
    return onClear?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? id)? onNotificationIdsChange,
    TResult Function(String? userId, String? role)? onStarted,
    TResult Function(List<LocalNotification>? notifications)? onSelectAll,
    TResult Function(List<LocalNotification>? notifications)? onUpdated,
    TResult Function()? onEditStatus,
    TResult Function()? onClear,
    required TResult orElse(),
  }) {
    if (onClear != null) {
      return onClear();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_OnNotificationIdsChange value)
    onNotificationIdsChange,
    required TResult Function(_OnStarted value) onStarted,
    required TResult Function(_OnSelectAll value) onSelectAll,
    required TResult Function(_OnUpdated value) onUpdated,
    required TResult Function(_OnEditStatus value) onEditStatus,
    required TResult Function(_OnClear value) onClear,
  }) {
    return onClear(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult? Function(_OnStarted value)? onStarted,
    TResult? Function(_OnSelectAll value)? onSelectAll,
    TResult? Function(_OnUpdated value)? onUpdated,
    TResult? Function(_OnEditStatus value)? onEditStatus,
    TResult? Function(_OnClear value)? onClear,
  }) {
    return onClear?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_OnNotificationIdsChange value)? onNotificationIdsChange,
    TResult Function(_OnStarted value)? onStarted,
    TResult Function(_OnSelectAll value)? onSelectAll,
    TResult Function(_OnUpdated value)? onUpdated,
    TResult Function(_OnEditStatus value)? onEditStatus,
    TResult Function(_OnClear value)? onClear,
    required TResult orElse(),
  }) {
    if (onClear != null) {
      return onClear(this);
    }
    return orElse();
  }
}

abstract class _OnClear implements NotificationEvent {
  const factory _OnClear() = _$OnClearImpl;
}

/// @nodoc
mixin _$NotificationState {
  LocalNotification? get notification => throw _privateConstructorUsedError;
  List<LocalNotification> get notifications =>
      throw _privateConstructorUsedError;
  Set<String> get notificationIds => throw _privateConstructorUsedError;

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationStateCopyWith<NotificationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationStateCopyWith<$Res> {
  factory $NotificationStateCopyWith(
    NotificationState value,
    $Res Function(NotificationState) then,
  ) = _$NotificationStateCopyWithImpl<$Res, NotificationState>;
  @useResult
  $Res call({
    LocalNotification? notification,
    List<LocalNotification> notifications,
    Set<String> notificationIds,
  });

  $LocalNotificationCopyWith<$Res>? get notification;
}

/// @nodoc
class _$NotificationStateCopyWithImpl<$Res, $Val extends NotificationState>
    implements $NotificationStateCopyWith<$Res> {
  _$NotificationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notification = freezed,
    Object? notifications = null,
    Object? notificationIds = null,
  }) {
    return _then(
      _value.copyWith(
            notification: freezed == notification
                ? _value.notification
                : notification // ignore: cast_nullable_to_non_nullable
                      as LocalNotification?,
            notifications: null == notifications
                ? _value.notifications
                : notifications // ignore: cast_nullable_to_non_nullable
                      as List<LocalNotification>,
            notificationIds: null == notificationIds
                ? _value.notificationIds
                : notificationIds // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
          )
          as $Val,
    );
  }

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocalNotificationCopyWith<$Res>? get notification {
    if (_value.notification == null) {
      return null;
    }

    return $LocalNotificationCopyWith<$Res>(_value.notification!, (value) {
      return _then(_value.copyWith(notification: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NotificationStateImplCopyWith<$Res>
    implements $NotificationStateCopyWith<$Res> {
  factory _$$NotificationStateImplCopyWith(
    _$NotificationStateImpl value,
    $Res Function(_$NotificationStateImpl) then,
  ) = __$$NotificationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    LocalNotification? notification,
    List<LocalNotification> notifications,
    Set<String> notificationIds,
  });

  @override
  $LocalNotificationCopyWith<$Res>? get notification;
}

/// @nodoc
class __$$NotificationStateImplCopyWithImpl<$Res>
    extends _$NotificationStateCopyWithImpl<$Res, _$NotificationStateImpl>
    implements _$$NotificationStateImplCopyWith<$Res> {
  __$$NotificationStateImplCopyWithImpl(
    _$NotificationStateImpl _value,
    $Res Function(_$NotificationStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notification = freezed,
    Object? notifications = null,
    Object? notificationIds = null,
  }) {
    return _then(
      _$NotificationStateImpl(
        notification: freezed == notification
            ? _value.notification
            : notification // ignore: cast_nullable_to_non_nullable
                  as LocalNotification?,
        notifications: null == notifications
            ? _value._notifications
            : notifications // ignore: cast_nullable_to_non_nullable
                  as List<LocalNotification>,
        notificationIds: null == notificationIds
            ? _value._notificationIds
            : notificationIds // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
      ),
    );
  }
}

/// @nodoc

class _$NotificationStateImpl
    with DiagnosticableTreeMixin
    implements _NotificationState {
  const _$NotificationStateImpl({
    this.notification = null,
    final List<LocalNotification> notifications = const [],
    final Set<String> notificationIds = const {},
  }) : _notifications = notifications,
       _notificationIds = notificationIds;

  @override
  @JsonKey()
  final LocalNotification? notification;
  final List<LocalNotification> _notifications;
  @override
  @JsonKey()
  List<LocalNotification> get notifications {
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notifications);
  }

  final Set<String> _notificationIds;
  @override
  @JsonKey()
  Set<String> get notificationIds {
    if (_notificationIds is EqualUnmodifiableSetView) return _notificationIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_notificationIds);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NotificationState(notification: $notification, notifications: $notifications, notificationIds: $notificationIds)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'NotificationState'))
      ..add(DiagnosticsProperty('notification', notification))
      ..add(DiagnosticsProperty('notifications', notifications))
      ..add(DiagnosticsProperty('notificationIds', notificationIds));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationStateImpl &&
            (identical(other.notification, notification) ||
                other.notification == notification) &&
            const DeepCollectionEquality().equals(
              other._notifications,
              _notifications,
            ) &&
            const DeepCollectionEquality().equals(
              other._notificationIds,
              _notificationIds,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    notification,
    const DeepCollectionEquality().hash(_notifications),
    const DeepCollectionEquality().hash(_notificationIds),
  );

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationStateImplCopyWith<_$NotificationStateImpl> get copyWith =>
      __$$NotificationStateImplCopyWithImpl<_$NotificationStateImpl>(
        this,
        _$identity,
      );
}

abstract class _NotificationState implements NotificationState {
  const factory _NotificationState({
    final LocalNotification? notification,
    final List<LocalNotification> notifications,
    final Set<String> notificationIds,
  }) = _$NotificationStateImpl;

  @override
  LocalNotification? get notification;
  @override
  List<LocalNotification> get notifications;
  @override
  Set<String> get notificationIds;

  /// Create a copy of NotificationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationStateImplCopyWith<_$NotificationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
