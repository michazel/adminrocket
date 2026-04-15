import 'package:freezed_annotation/freezed_annotation.dart';

part 'holiday.freezed.dart';
part 'holiday.g.dart';

@freezed
class Holiday with _$Holiday {
  const factory Holiday({
    String? id,
    String? title,
    String? desc,
    DateTime? dateFrom,
    DateTime? dateUntil,
    DateTime? timeFrom,
    DateTime? timeUntil,
    DateTime? createdAt,
    DateTime? updatedAt
  }) = _Holiday;

  factory Holiday.fromJson(Map<String, dynamic> json) => _$HolidayFromJson(json);
}