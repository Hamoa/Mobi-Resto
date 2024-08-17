part of 'manager_bloc.dart';

@immutable
abstract class ManagerState {}

class ManagerInitial extends ManagerState {}

class ManagerFailure extends ManagerState {
  final String message;
  ManagerFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class ManagerLoading extends ManagerState {}

class ManagerSuccess extends ManagerState {}

class ManagerLoaded extends ManagerState {
  final List<ManagerModel>? managers;
  ManagerLoaded({required this.managers});

  @override
  List<Object> get props => [managers!];
}
