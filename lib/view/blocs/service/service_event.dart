part of 'service_bloc.dart';

@freezed
class ServiceEvent with _$ServiceEvent {
  const factory ServiceEvent.onAreaIdsChange({
    final String? id
  }) = _OnAreaIdsChange;

  const factory ServiceEvent.onAreaActiveIdsChange({
    final String? id
  }) = _OnAreaActiveIdsChange;

  const factory ServiceEvent.onServiceIdsChange({
    final String? id
  }) = _OnServiceIdsChange;

  const factory ServiceEvent.onCategoryIdsChange({
    final String? id
  }) = _OnCategoryIdsChange;

  const factory ServiceEvent.onAddArea({
    final Area? area,
  }) = _OnAddArea;

  const factory ServiceEvent.onAddCategory({
    final CategoryService? category,
  }) = _OnAddCategory;

  const factory ServiceEvent.onEditCategory({
    final CategoryService? category,
  }) = _OnEditCategory;

  const factory ServiceEvent.onEditArea({
    final Area? area,
  }) = _OnEditArea;
  
  const factory ServiceEvent.onAddService({
    final Service? service,
    final String? categoryid,
  }) = _OnAddService;

  const factory ServiceEvent.onEditService({
    final Service? service,
    final String? categoryid,
  }) = _OnEditService;

  const factory ServiceEvent.onLoadAndWait({
    required Completer<void> completer,
  }) = _OnLoadAndWait;

  const factory ServiceEvent.onDeleteService() = _OnDeleteService;

  const factory ServiceEvent.onDeleteCategory() = _OnDeleteCategory;

  const factory ServiceEvent.onDeleteArea() = _OnDeleteArea;

  const factory ServiceEvent.onLoadService() = _OnLoadService;

  const factory ServiceEvent.onResetIds() = _OnResetIds;

  const factory ServiceEvent.onResetStatus() = _OnResetStatus;

  const factory ServiceEvent.onReset() = _OnReset;
}