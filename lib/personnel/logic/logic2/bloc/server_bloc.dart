import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:geres/personnel/data/repository/employee_repository.dart';

import '../../../data/models/server_model.dart';

part 'server_event.dart';
part 'server_state.dart';

class ServerBloc extends Bloc<ServerEvent, ServerState> {
  EmployeeRepository employeeRepository;
  ServerBloc({required this.employeeRepository}) : super(ServerInitial()) {
    on<LoadListServersByResto>((event, emit) async {
      // TODO: implement event handler
      emit(ServerLoading());
      var listservers =
          await employeeRepository.fetchServersByRestoId(event.idResto);
      print("objet 2");
      print(listservers);
      if (listservers != null) {
        emit(ServersLoaded(servers: listservers));
      } else {
        emit(ServerFailure(message: 'echec Laod-servers'));
      }
    });
  }
}
