part of 'getter_bloc.dart';

@freezed
class GetterEvent with _$GetterEvent {
  const factory GetterEvent.onAddProfile({
    final User? user,
  }) = _OnAddProfile;

  const factory GetterEvent.onEditPoint({
    int? point,
    User? user,
  }) = _OnEditPoint;

  const factory GetterEvent.onSearchUser({
    required String query,
  }) = _OnSearchUser;

  const factory GetterEvent.onEditRoleUser({
    final User? user
  }) = _OnEditRoleUser;

  const factory GetterEvent.onLoadAndWait({
    required Completer<void> completer,
  }) = _OnLoadAndWait;

  const factory GetterEvent.onLoad() = _OnLoad;

  const factory GetterEvent.onResetStatus() = _OnResetStatus;
}