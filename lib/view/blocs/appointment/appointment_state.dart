part of 'appointment_bloc.dart';

@freezed
class AppointmentState with _$AppointmentState {
  const factory AppointmentState({
    @Default([]) List<Appt> appts,
    @Default([]) List<User> searchedUsers,
    @Default([]) List<Car> searchedCars,
    @Default(<String>{}) Set<String> blockedSlotKeys,
    @Default([]) List<String> slotKeys,
    @Default(null) Appt? appt, 
    @Default(null) Service? redeemService, 
    @Default(null) DateTime? date,
    @Default(null) DateTime? time,
    @Default(null) Car? selectedCar,
    @Default(null) User? selectedUser,
    @Default(null) String? selectedPayment,
    @Default([]) List<Service> selectedServices,
    @Default(null) Area? selectedArea,
    @Default(0) int selectedIndex,
    @Default(null) DateTime? selectedDate,
    @Default(StatusNow.initial) StatusNow status,
    @Default('') String message,
  }) = _ApppoinmentState;

  factory AppointmentState.initial() => const AppointmentState();
}
