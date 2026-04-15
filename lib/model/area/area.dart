import 'package:freezed_annotation/freezed_annotation.dart';

part 'area.freezed.dart';
part 'area.g.dart';

@freezed
class Area with _$Area {
  const factory Area({
    String? id,
    String? name,
    String? desc,
    bool? isActive,
    List<String>? allowedCategories,
    DateTime? createdAt,
    DateTime? updatedAt
  }) = _Area;

  factory Area.fromJson(Map<String, dynamic> json) => _$AreaFromJson(json);
}