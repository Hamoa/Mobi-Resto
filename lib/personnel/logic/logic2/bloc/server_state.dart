part of 'server_bloc.dart';

@immutable
abstract class ServerState {}

class ServerInitial extends ServerState {}

class ServerFailure extends ServerState {
  final String message;
  ServerFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class ServerLoading extends ServerState {}

class ServerSuccess extends ServerState {}

class ServersLoaded extends ServerState {
  final List<ServerModel>? servers;
  ServersLoaded({required this.servers});

  @override
  List<Object> get props => [servers!];
}
