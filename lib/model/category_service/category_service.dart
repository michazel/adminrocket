import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_service.freezed.dart';
part 'category_service.g.dart';

@freezed
class CategoryService with _$CategoryService {
  const factory CategoryService({
    String? id,
    String? category,
    String? choose,
    bool? isMandatory,
    DateTime? createdAt,
    DateTime? updatedAt
  }) = _CategoryService;

  factory CategoryService.fromJson(Map<String, dynamic> json) => _$CategoryServiceFromJson(json);
}