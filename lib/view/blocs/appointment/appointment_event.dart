part of 'appointment_bloc.dart';

@freezed
class AppointmentEvent with _$AppointmentEvent {
  const factory AppointmentEvent.onSlotKeysChange({
    final List<String>? slotKeys,
  }) = _OnSlotKeysChange;

  const factory AppointmentEvent.onDateChange({
    final DateTime? date,
  }) = _OnDateChange;

  const factory AppointmentEvent.onTimeChange({
    final DateTime? time,
  }) = _OnTimeChange;

  const factory AppointmentEvent.onSelectedCarChange({
    final Car? selectedCar
  }) = _OnSelectedCarChange;

  const factory AppointmentEvent.onSelectedUserChange({
    final User? selectedUser
  }) = _OnSelectedUserChange;
  
  const factory AppointmentEvent.onSelectedPaymentChange({
    final String? selectedPayment
  }) = _OnSelectedPaymentChange;

  const factory AppointmentEvent.onSelectedServiceChange({
    final Service? selectedService,
    final String? choose,
  }) = _OnSelectedServiceChange;

  const factory AppointmentEvent.onSelectedAreaChange({
    final Area? selectedArea
  }) = _OnSelectedAreaChange;

  const factory AppointmentEvent.onAddAppt({
    final Appt? appt,
  }) = _OnAddAppt;

  const factory AppointmentEvent.onCheckout() = _OnCheckout;

  const factory AppointmentEvent.onEditApptSlot({
    final String? apptId,
    final List<String>? slotKeys
  }) = _OnEditApptSlot;

  const factory AppointmentEvent.onFinished({
    final String? apptId,
  }) = _OnFinished;

  const factory AppointmentEvent.onPaymentDone({
    final String? apptId,
  }) = _OnPaymentDone;

  const factory AppointmentEvent.onIndexChange({
    final int? index
  }) = _OnIndexChange;

  const factory AppointmentEvent.onSearchUser({
    required String query,
    required List<User> users,
  }) = _OnSearchUser;

  const factory AppointmentEvent.onSearchCar({
    required String query,
    required List<Car> cars,
  }) = _OnSearchCar;

  const factory AppointmentEvent.onUpdated({
    final List<Appt>? appts
  }) = _OnUpdated;

  const factory AppointmentEvent.onSelectedDateChange({
    final DateTime? selectedDate,
  }) = _OnSelectedDateChange;

  const factory AppointmentEvent.onSelectedRedeem({
    final Service? service
  }) = _OnSelectedRedeem;

  const factory AppointmentEvent.onRecalculateSlots({
    final List<Area>? areas,
    final List<CategoryService>? categories,
    final List<Schedule>? schedules
  }) = _OnRecalculateSlots;

  const factory AppointmentEvent.onStarted() = _OnStarted;

  const factory AppointmentEvent.onResetStatus() = _OnResetStatus;

  const factory AppointmentEvent.onResetSelectedData() = _onResetSelectedData;

  const factory AppointmentEvent.onResetForm() = _OnResetForm;
}