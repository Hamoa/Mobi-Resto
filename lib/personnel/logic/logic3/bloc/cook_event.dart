part of 'cook_bloc.dart';

abstract class CookEvent {
  const CookEvent();

  // @override
  // List<Object> get props => [];
}

class LoadListCooksByResto extends CookEvent {
  final String idResto;

  LoadListCooksByResto({required this.idResto});
}
