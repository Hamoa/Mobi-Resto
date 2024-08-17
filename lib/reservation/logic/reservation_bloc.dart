import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:geres/admin/restaurant/logic/restaurant_bloc.dart';

import '../data/reservation_model.dart';
import '../data/reservation_repository.dart';

part 'reservation_event.dart';
part 'reservation_state.dart';

class ReservationBloc extends Bloc<ReservationEvent, ReservationState> {
  final ReservationRepository reservationRepository;
  ReservationBloc({required this.reservationRepository})
      : super(ReservationInitial()) {
    on<AddReservationRequest>((event, emit) async {
      // TODO: implement event handler
      emit(ReservationLoading());

      try {
        await reservationRepository.addReservation(event.res);
        emit(ReservationSuccess());
      } catch (e) {
        emit(ReservationFailure(message: 'echec add-reservation'));
      }
    });
  }
}
