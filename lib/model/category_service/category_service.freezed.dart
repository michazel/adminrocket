// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CategoryService _$CategoryServiceFromJson(Map<String, dynamic> json) {
  return _CategoryService.fromJson(json);
}

/// @nodoc
mixin _$CategoryService {
  String? get id => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get choose => throw _privateConstructorUsedError;
  bool? get isMandatory => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CategoryService to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryService
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryServiceCopyWith<CategoryService> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryServiceCopyWith<$Res> {
  factory $CategoryServiceCopyWith(
    CategoryService value,
    $Res Function(CategoryService) then,
  ) = _$CategoryServiceCopyWithImpl<$Res, CategoryService>;
  @useResult
  $Res call({
    String? id,
    String? category,
    String? choose,
    bool? isMandatory,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$CategoryServiceCopyWithImpl<$Res, $Val extends CategoryService>
    implements $CategoryServiceCopyWith<$Res> {
  _$CategoryServiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryService
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? category = freezed,
    Object? choose = freezed,
    Object? isMandatory = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            choose: freezed == choose
                ? _value.choose
                : choose // ignore: cast_nullable_to_non_nullable
                      as String?,
            isMandatory: freezed == isMandatory
                ? _value.isMandatory
                : isMandatory // ignore: cast_nullable_to_non_nullable
                      as bool?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryServiceImplCopyWith<$Res>
    implements $CategoryServiceCopyWith<$Res> {
  factory _$$CategoryServiceImplCopyWith(
    _$CategoryServiceImpl value,
    $Res Function(_$CategoryServiceImpl) then,
  ) = __$$CategoryServiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? id,
    String? category,
    String? choose,
    bool? isMandatory,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$CategoryServiceImplCopyWithImpl<$Res>
    extends _$CategoryServiceCopyWithImpl<$Res, _$CategoryServiceImpl>
    implements _$$CategoryServiceImplCopyWith<$Res> {
  __$$CategoryServiceImplCopyWithImpl(
    _$CategoryServiceImpl _value,
    $Res Function(_$CategoryServiceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryService
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? category = freezed,
    Object? choose = freezed,
    Object? isMandatory = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CategoryServiceImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        choose: freezed == choose
            ? _value.choose
            : choose // ignore: cast_nullable_to_non_nullable
                  as String?,
        isMandatory: freezed == isMandatory
            ? _value.isMandatory
            : isMandatory // ignore: cast_nullable_to_non_nullable
                  as bool?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryServiceImpl implements _CategoryService {
  const _$CategoryServiceImpl({
    this.id,
    this.category,
    this.choose,
    this.isMandatory,
    this.createdAt,
    this.updatedAt,
  });

  factory _$CategoryServiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryServiceImplFromJson(json);

  @override
  final String? id;
  @override
  final String? category;
  @override
  final String? choose;
  @override
  final bool? isMandatory;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CategoryService(id: $id, category: $category, choose: $choose, isMandatory: $isMandatory, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryServiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.choose, choose) || other.choose == choose) &&
            (identical(other.isMandatory, isMandatory) ||
                other.isMandatory == isMandatory) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    category,
    choose,
    isMandatory,
    createdAt,
    updatedAt,
  );

  /// Create a copy of CategoryService
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryServiceImplCopyWith<_$CategoryServiceImpl> get copyWith =>
      __$$CategoryServiceImplCopyWithImpl<_$CategoryServiceImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryServiceImplToJson(this);
  }
}

abstract class _CategoryService implements CategoryService {
  const factory _CategoryService({
    final String? id,
    final String? category,
    final String? choose,
    final bool? isMandatory,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$CategoryServiceImpl;

  factory _CategoryService.fromJson(Map<String, dynamic> json) =
      _$CategoryServiceImpl.fromJson;

  @override
  String? get id;
  @override
  String? get category;
  @override
  String? get choose;
  @override
  bool? get isMandatory;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of CategoryService
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryServiceImplCopyWith<_$CategoryServiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
