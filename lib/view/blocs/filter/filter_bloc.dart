import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

part 'filter_event.dart';
part 'filter_state.dart';
part 'filter_bloc.freezed.dart';

@injectable
class FilterBloc extends Bloc<FilterEvent, FilterState> {
  FilterBloc() : super(FilterState.initial()) {
    on<FilterEvent>((event, emit) {
      event.when(  
        onServiceChange: (service) {
          final newSelected = Set<String>.from(state.selectedServices ?? {});
          if (newSelected.contains(service)) {
            newSelected.remove(service);
          } else {
            newSelected.add(service!);
          }
          emit(state.copyWith(selectedServices: newSelected));
        },
        onTypeChange: (type) {
          emit(state.copyWith(
            selectedType: type
          ));
        },
        onSizeChange: (size) {
          emit(state.copyWith(
            selectedSize: size
          ));
        },
        onSelectedDateChange: (selectedDate) {
          emit(state.copyWith(  
            selectedDate: selectedDate
          ));
        },
        onSelectedModeChange: (mode) {
          emit(state.copyWith(  
            mode: mode
          ));
        },
        onReset: () {
          emit(FilterState.initial());
        }
      );
    });
  }
}
