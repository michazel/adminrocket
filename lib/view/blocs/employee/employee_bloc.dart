import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'employee_event.dart';
part 'employee_state.dart';
part 'employee_bloc.freezed.dart';

@injectable
class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  EmployeeBloc() : super(EmployeeState.initial()) {
    on<EmployeeEvent>((event, emit) {
      event.when(  
        onSearchUser: (query, users) {
          final queryLower = query.toLowerCase();
          final allUsers = users;

          final filtered = allUsers.where((u) {
            final name = u.name?.toLowerCase() ?? '';
            return queryLower.isNotEmpty && name.contains(queryLower);
          }).toList();

          emit(state.copyWith(searchedUsers: filtered));
        },
        onSelectedUserChange: (selectedUser) {
          emit(state.copyWith(  
            selectedUser: selectedUser 
          ));
        },
      );
    });
  }
}
