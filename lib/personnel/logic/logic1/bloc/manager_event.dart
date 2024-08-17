part of 'manager_bloc.dart';

abstract class ManagerEvent {
  const ManagerEvent();

  // @override
  // List<Object> get props => [];
}

class LoadListManagersByResto extends ManagerEvent {
  final String idResto;

  LoadListManagersByResto({required this.idResto});
}
