import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/cook_model.dart';
import '../../../data/repository/employee_repository.dart';

part 'cook_event.dart';
part 'cook_state.dart';

class CookBloc extends Bloc<CookEvent, CookState> {
  EmployeeRepository employeeRepository;
  CookBloc({required this.employeeRepository}) : super(CookInitial()) {
    on<LoadListCooksByResto>((event, emit) async {
      // TODO: implement event handler
      emit(CookLoading());
      var listCooks =
          await employeeRepository.fetchCooksByRestoId(event.idResto);
      print("objet 2");
      print(listCooks);
      if (listCooks != null) {
        emit(CooksLoaded(cooks: listCooks));
      } else {
        emit(CookFailure(message: 'echec Laod-Cooks'));
      }
    });
  }
}
