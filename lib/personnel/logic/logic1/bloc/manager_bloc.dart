import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../data/models/manager_model.dart';
import '../../../data/repository/employee_repository.dart';

part 'manager_event.dart';
part 'manager_state.dart';

class ManagerBloc extends Bloc<ManagerEvent, ManagerState> {
  EmployeeRepository employeeRepository;
  ManagerBloc({required this.employeeRepository}) : super(ManagerInitial()) {
    on<LoadListManagersByResto>((event, emit) async {
      // TODO: implement event handler
      emit(ManagerLoading());
      var listManagers =
          await employeeRepository.fetchManagersByRestoId(event.idResto);
      print("objet 2");
      print(listManagers);
      if (listManagers != null) {
        emit(ManagerLoaded(managers: listManagers));
      } else {
        emit(ManagerFailure(message: 'echec Laod-Managers'));
      }
    });
  }
}
