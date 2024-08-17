part of 'server_bloc.dart';

abstract class ServerEvent {
  const ServerEvent();

  // @override
  // List<Object> get props => [];
}

class LoadListServersByResto extends ServerEvent {
  final String idResto;

  LoadListServersByResto({required this.idResto});
}
