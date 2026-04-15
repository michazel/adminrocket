part of 'service_bloc.dart';

@freezed
class ServiceState with _$ServiceState {
  const factory ServiceState({
    @Default(null) CategoryService? category,
    @Default(null) Service? service,
    @Default(null) Area? area,
    @Default([]) List<CategoryService> categories,
    @Default([]) List<Service> services,
    @Default([]) List<Area> areas,
    @Default({}) Set<String> serviceIds,
    @Default({}) Set<String> categoryIds,
    @Default({}) Set<String> areaIds,
    @Default({}) Set<String> areaActiveIds,
    @Default(StatusNow.initial) StatusNow status,
    @Default('') String message,
  }) = _ServiceState;

  factory ServiceState.initial() => const ServiceState();
}
