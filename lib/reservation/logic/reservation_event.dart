part of 'reservation_bloc.dart';

abstract class ReservationEvent {
  const ReservationEvent();

  // @override
  // List<Object> get props => [];
}

class AddReservationRequest extends ReservationEvent {
  final ReservationModel res;

  AddReservationRequest({required this.res});
}
