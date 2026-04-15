import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:flutter/material.dart';

class AppLifecycleObserver with WidgetsBindingObserver {
  final AppointmentBloc bloc;

  AppLifecycleObserver(this.bloc) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      bloc.add(const AppointmentEvent.onStarted());
    }
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
  }
}
