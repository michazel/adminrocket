// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Appt _$ApptFromJson(Map<String, dynamic> json) {
  return _Appt.fromJson(json);
}

/// @nodoc
mixin _$Appt {
  String? get id => throw _privateConstructorUsedError;
  String? get branchId => throw _privateConstructorUsedError;
  User? get user => throw _privateConstructorUsedError;
  List<String>? get slotKeys => throw _privateConstructorUsedError;
  List<Service>? get services => throw _privateConstructorUsedError;
  List<Area>? get areas => throw _privateConstructorUsedError;
  Car? get car => throw _privateConstructorUsedError;
  String? get shift => throw _privateConstructorUsedError;
  String? get statusAppt => throw _privateConstructorUsedError;
  String? get statusPayment => throw _privateConstructorUsedError;
  int? get getPoint => throw _privateConstructorUsedError;
  int? get usedPoint => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String? get paymentName => throw _privateConstructorUsedError;
  int? get redeem => throw _privateConstructorUsedError;
  int? get compliment => throw _privateConstructorUsedError;
  int? get totalPrice => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get datePayment => throw _privateConstructorUsedError;

  /// Serializes this Appt to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Appt
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApptCopyWith<Appt> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApptCopyWith<$Res> {
  factory $ApptCopyWith(Appt value, $Res Function(Appt) then) =
      _$ApptCopyWithImpl<$Res, Appt>;
  @useResult
  $Res call({
    String? id,
    String? branchId,
    User? user,
    List<String>? slotKeys,
    List<Service>? services,
    List<Area>? areas,
    Car? car,
    String? shift,
    String? statusAppt,
    String? statusPayment,
    int? getPoint,
    int? usedPoint,
    String? paymentMethod,
    String? paymentName,
    int? redeem,
    int? compliment,
    int? totalPrice,
    String? note,
    DateTime? createdAt,
    DateTime? datePayment,
  });

  $UserCopyWith<$Res>? get user;
  $CarCopyWith<$Res>? get car;
}

/// @nodoc
class _$ApptCopyWithImpl<$Res, $Val extends Appt>
    implements $ApptCopyWith<$Res> {
  _$ApptCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Appt
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? branchId = freezed,
    Object? user = freezed,
    Object? slotKeys = freezed,
    Object? services = freezed,
    Object? areas = freezed,
    Object? car = freezed,
    Object? shift = freezed,
    Object? statusAppt = freezed,
    Object? statusPayment = freezed,
    Object? getPoint = freezed,
    Object? usedPoint = freezed,
    Object? paymentMethod = freezed,
    Object? paymentName = freezed,
    Object? redeem = freezed,
    Object? compliment = freezed,
    Object? totalPrice = freezed,
    Object? note = freezed,
    Object? createdAt = freezed,
    Object? datePayment = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            branchId: freezed == branchId
                ? _value.branchId
                : branchId // ignore: cast_nullable_to_non_nullable
                      as String?,
            user: freezed == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as User?,
            slotKeys: freezed == slotKeys
                ? _value.slotKeys
                : slotKeys // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            services: freezed == services
                ? _value.services
                : services // ignore: cast_nullable_to_non_nullable
                      as List<Service>?,
            areas: freezed == areas
                ? _value.areas
                : areas // ignore: cast_nullable_to_non_nullable
                      as List<Area>?,
            car: freezed == car
                ? _value.car
                : car // ignore: cast_nullable_to_non_nullable
                      as Car?,
            shift: freezed == shift
                ? _value.shift
                : shift // ignore: cast_nullable_to_non_nullable
                      as String?,
            statusAppt: freezed == statusAppt
                ? _value.statusAppt
                : statusAppt // ignore: cast_nullable_to_non_nullable
                      as String?,
            statusPayment: freezed == statusPayment
                ? _value.statusPayment
                : statusPayment // ignore: cast_nullable_to_non_nullable
                      as String?,
            getPoint: freezed == getPoint
                ? _value.getPoint
                : getPoint // ignore: cast_nullable_to_non_nullable
                      as int?,
            usedPoint: freezed == usedPoint
                ? _value.usedPoint
                : usedPoint // ignore: cast_nullable_to_non_nullable
                      as int?,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentName: freezed == paymentName
                ? _value.paymentName
                : paymentName // ignore: cast_nullable_to_non_nullable
                      as String?,
            redeem: freezed == redeem
                ? _value.redeem
                : redeem // ignore: cast_nullable_to_non_nullable
                      as int?,
            compliment: freezed == compliment
                ? _value.compliment
                : compliment // ignore: cast_nullable_to_non_nullable
                      as int?,
            totalPrice: freezed == totalPrice
                ? _value.totalPrice
                : totalPrice // ignore: cast_nullable_to_non_nullable
                      as int?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            datePayment: freezed == datePayment
                ? _value.datePayment
                : datePayment // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of Appt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of Appt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CarCopyWith<$Res>? get car {
    if (_value.car == null) {
      return null;
    }

    return $CarCopyWith<$Res>(_value.car!, (value) {
      return _then(_value.copyWith(car: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ApptImplCopyWith<$Res> implements $ApptCopyWith<$Res> {
  factory _$$ApptImplCopyWith(
    _$ApptImpl value,
    $Res Function(_$ApptImpl) then,
  ) = __$$ApptImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? id,
    String? branchId,
    User? user,
    List<String>? slotKeys,
    List<Service>? services,
    List<Area>? areas,
    Car? car,
    String? shift,
    String? statusAppt,
    String? statusPayment,
    int? getPoint,
    int? usedPoint,
    String? paymentMethod,
    String? paymentName,
    int? redeem,
    int? compliment,
    int? totalPrice,
    String? note,
    DateTime? createdAt,
    DateTime? datePayment,
  });

  @override
  $UserCopyWith<$Res>? get user;
  @override
  $CarCopyWith<$Res>? get car;
}

/// @nodoc
class __$$ApptImplCopyWithImpl<$Res>
    extends _$ApptCopyWithImpl<$Res, _$ApptImpl>
    implements _$$ApptImplCopyWith<$Res> {
  __$$ApptImplCopyWithImpl(_$ApptImpl _value, $Res Function(_$ApptImpl) _then)
    : super(_value, _then);

  /// Create a copy of Appt
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? branchId = freezed,
    Object? user = freezed,
    Object? slotKeys = freezed,
    Object? services = freezed,
    Object? areas = freezed,
    Object? car = freezed,
    Object? shift = freezed,
    Object? statusAppt = freezed,
    Object? statusPayment = freezed,
    Object? getPoint = freezed,
    Object? usedPoint = freezed,
    Object? paymentMethod = freezed,
    Object? paymentName = freezed,
    Object? redeem = freezed,
    Object? compliment = freezed,
    Object? totalPrice = freezed,
    Object? note = freezed,
    Object? createdAt = freezed,
    Object? datePayment = freezed,
  }) {
    return _then(
      _$ApptImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        branchId: freezed == branchId
            ? _value.branchId
            : branchId // ignore: cast_nullable_to_non_nullable
                  as String?,
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        slotKeys: freezed == slotKeys
            ? _value._slotKeys
            : slotKeys // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        services: freezed == services
            ? _value._services
            : services // ignore: cast_nullable_to_non_nullable
                  as List<Service>?,
        areas: freezed == areas
            ? _value._areas
            : areas // ignore: cast_nullable_to_non_nullable
                  as List<Area>?,
        car: freezed == car
            ? _value.car
            : car // ignore: cast_nullable_to_non_nullable
                  as Car?,
        shift: freezed == shift
            ? _value.shift
            : shift // ignore: cast_nullable_to_non_nullable
                  as String?,
        statusAppt: freezed == statusAppt
            ? _value.statusAppt
            : statusAppt // ignore: cast_nullable_to_non_nullable
                  as String?,
        statusPayment: freezed == statusPayment
            ? _value.statusPayment
            : statusPayment // ignore: cast_nullable_to_non_nullable
                  as String?,
        getPoint: freezed == getPoint
            ? _value.getPoint
            : getPoint // ignore: cast_nullable_to_non_nullable
                  as int?,
        usedPoint: freezed == usedPoint
            ? _value.usedPoint
            : usedPoint // ignore: cast_nullable_to_non_nullable
                  as int?,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentName: freezed == paymentName
            ? _value.paymentName
            : paymentName // ignore: cast_nullable_to_non_nullable
                  as String?,
        redeem: freezed == redeem
            ? _value.redeem
            : redeem // ignore: cast_nullable_to_non_nullable
                  as int?,
        compliment: freezed == compliment
            ? _value.compliment
            : compliment // ignore: cast_nullable_to_non_nullable
                  as int?,
        totalPrice: freezed == totalPrice
            ? _value.totalPrice
            : totalPrice // ignore: cast_nullable_to_non_nullable
                  as int?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        datePayment: freezed == datePayment
            ? _value.datePayment
            : datePayment // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ApptImpl implements _Appt {
  const _$ApptImpl({
    this.id,
    this.branchId,
    this.user,
    final List<String>? slotKeys,
    final List<Service>? services,
    final List<Area>? areas,
    this.car,
    this.shift,
    this.statusAppt,
    this.statusPayment,
    this.getPoint,
    this.usedPoint,
    this.paymentMethod,
    this.paymentName,
    this.redeem,
    this.compliment,
    this.totalPrice,
    this.note,
    this.createdAt,
    this.datePayment,
  }) : _slotKeys = slotKeys,
       _services = services,
       _areas = areas;

  factory _$ApptImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApptImplFromJson(json);

  @override
  final String? id;
  @override
  final String? branchId;
  @override
  final User? user;
  final List<String>? _slotKeys;
  @override
  List<String>? get slotKeys {
    final value = _slotKeys;
    if (value == null) return null;
    if (_slotKeys is EqualUnmodifiableListView) return _slotKeys;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Service>? _services;
  @override
  List<Service>? get services {
    final value = _services;
    if (value == null) return null;
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<Area>? _areas;
  @override
  List<Area>? get areas {
    final value = _areas;
    if (value == null) return null;
    if (_areas is EqualUnmodifiableListView) return _areas;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Car? car;
  @override
  final String? shift;
  @override
  final String? statusAppt;
  @override
  final String? statusPayment;
  @override
  final int? getPoint;
  @override
  final int? usedPoint;
  @override
  final String? paymentMethod;
  @override
  final String? paymentName;
  @override
  final int? redeem;
  @override
  final int? compliment;
  @override
  final int? totalPrice;
  @override
  final String? note;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? datePayment;

  @override
  String toString() {
    return 'Appt(id: $id, branchId: $branchId, user: $user, slotKeys: $slotKeys, services: $services, areas: $areas, car: $car, shift: $shift, statusAppt: $statusAppt, statusPayment: $statusPayment, getPoint: $getPoint, usedPoint: $usedPoint, paymentMethod: $paymentMethod, paymentName: $paymentName, redeem: $redeem, compliment: $compliment, totalPrice: $totalPrice, note: $note, createdAt: $createdAt, datePayment: $datePayment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApptImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.user, user) || other.user == user) &&
            const DeepCollectionEquality().equals(other._slotKeys, _slotKeys) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            const DeepCollectionEquality().equals(other._areas, _areas) &&
            (identical(other.car, car) || other.car == car) &&
            (identical(other.shift, shift) || other.shift == shift) &&
            (identical(other.statusAppt, statusAppt) ||
                other.statusAppt == statusAppt) &&
            (identical(other.statusPayment, statusPayment) ||
                other.statusPayment == statusPayment) &&
            (identical(other.getPoint, getPoint) ||
                other.getPoint == getPoint) &&
            (identical(other.usedPoint, usedPoint) ||
                other.usedPoint == usedPoint) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.paymentName, paymentName) ||
                other.paymentName == paymentName) &&
            (identical(other.redeem, redeem) || other.redeem == redeem) &&
            (identical(other.compliment, compliment) ||
                other.compliment == compliment) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.datePayment, datePayment) ||
                other.datePayment == datePayment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    branchId,
    user,
    const DeepCollectionEquality().hash(_slotKeys),
    const DeepCollectionEquality().hash(_services),
    const DeepCollectionEquality().hash(_areas),
    car,
    shift,
    statusAppt,
    statusPayment,
    getPoint,
    usedPoint,
    paymentMethod,
    paymentName,
    redeem,
    compliment,
    totalPrice,
    note,
    createdAt,
    datePayment,
  ]);

  /// Create a copy of Appt
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApptImplCopyWith<_$ApptImpl> get copyWith =>
      __$$ApptImplCopyWithImpl<_$ApptImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApptImplToJson(this);
  }
}

abstract class _Appt implements Appt {
  const factory _Appt({
    final String? id,
    final String? branchId,
    final User? user,
    final List<String>? slotKeys,
    final List<Service>? services,
    final List<Area>? areas,
    final Car? car,
    final String? shift,
    final String? statusAppt,
    final String? statusPayment,
    final int? getPoint,
    final int? usedPoint,
    final String? paymentMethod,
    final String? paymentName,
    final int? redeem,
    final int? compliment,
    final int? totalPrice,
    final String? note,
    final DateTime? createdAt,
    final DateTime? datePayment,
  }) = _$ApptImpl;

  factory _Appt.fromJson(Map<String, dynamic> json) = _$ApptImpl.fromJson;

  @override
  String? get id;
  @override
  String? get branchId;
  @override
  User? get user;
  @override
  List<String>? get slotKeys;
  @override
  List<Service>? get services;
  @override
  List<Area>? get areas;
  @override
  Car? get car;
  @override
  String? get shift;
  @override
  String? get statusAppt;
  @override
  String? get statusPayment;
  @override
  int? get getPoint;
  @override
  int? get usedPoint;
  @override
  String? get paymentMethod;
  @override
  String? get paymentName;
  @override
  int? get redeem;
  @override
  int? get compliment;
  @override
  int? get totalPrice;
  @override
  String? get note;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get datePayment;

  /// Create a copy of Appt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApptImplCopyWith<_$ApptImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
