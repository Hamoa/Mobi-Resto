part of 'cook_bloc.dart';

@immutable
abstract class CookState {}

class CookInitial extends CookState {}

class CookFailure extends CookState {
  final String message;
  CookFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class CookLoading extends CookState {}

class CookSuccess extends CookState {}

class CooksLoaded extends CookState {
  final List<CookModel>? cooks;
  CooksLoaded({required this.cooks});

  @override
  List<Object> get props => [cooks!];
}
