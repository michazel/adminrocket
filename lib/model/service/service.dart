import 'package:freezed_annotation/freezed_annotation.dart';

part 'service.freezed.dart';
part 'service.g.dart';

@freezed
class Service with _$Service {
  const factory Service({
    String? id,
    String? categoryId,
    String? name,
    int? duration,
    int? point,
    bool? isRedeem,
    bool? isCompliment,
    Map<String, int>? price,
    DateTime? createdAt,
    DateTime? updatedAt
  }) = _Service;

  factory Service.fromJson(Map<String, dynamic> json) => _$ServiceFromJson(json);
}