import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

part 'finance_event.dart';
part 'finance_state.dart';
part 'finance_bloc.freezed.dart';

@injectable
class FinanceBloc extends Bloc<FinanceEvent, FinanceState> {
  FinanceBloc() : super(FinanceState.initial()) {
    on<FinanceEvent>((event, emit) {
      event.when(
        onSelectedDateChange: (selectedDate) {
          emit(state.copyWith(  
            selectedDate: selectedDate
          ));
        },
        onDateChange: (date) {
          emit(state.copyWith(  
            date: date
          ));
        },
        onTimeChange: (time) {
          emit(state.copyWith(  
            time: time
          ));
        },
        onSourceChange: (source) {
          emit(state.copyWith(  
            selectedSource: source
          ));
        },
        onCategoryChange: (category) {
          emit(state.copyWith(  
            selectedCategory: category
          ));
        },
        onFinanceChange: (price, subCategory, subSource) {
          emit(state.copyWith(  
            price: price ?? state.price,
            subCategory: subCategory ?? state.subCategory,
            subSource: subSource ?? state.subSource
          ));
        },
      );
    });
  }
}