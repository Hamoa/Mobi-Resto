part of 'reservation_bloc.dart';

@immutable
abstract class ReservationState {}

class ReservationInitial extends ReservationState {}

class ReservationFailure extends ReservationState {
  final String message;
  ReservationFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class ReservationLoading extends ReservationState {}

class ReservationSuccess extends ReservationState {}

class ReservationsLoaded extends ReservationState {
  final List<ReservationModel>? reservations;
  ReservationsLoaded({required this.reservations});

  @override
  List<Object> get props => [reservations!];
}
