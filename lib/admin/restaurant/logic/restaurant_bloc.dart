import 'package:bloc/bloc.dart';
import 'package:geres/admin/restaurant/data/restaurant_model.dart';
import 'package:meta/meta.dart';

import '../data/restaurant_repository.dart';

part 'restaurant_event.dart';
part 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final RestaurantRepository restaurantRepository;
  RestaurantBloc({required this.restaurantRepository})
      : super(RestaurantInitial()) {
    on<AddRestaurant>((event, emit) async {
      // TODO: implement event handler
      emit(RestaurantLoading());
      var resto = await restaurantRepository.saveRestaurant(event.res);
      if (resto != null) {
        emit(RestaurantSuccess(resto: resto));
      } else {
        emit(RestaurantFailure(message: 'echec add-restaurant'));
      }
    });

    on<LoadRestaurantByOwner>((event, emit) async {
      emit(RestaurantLoading());
      var restos =
          await restaurantRepository.getRestaurantsByOwnerId(event.idProprio);
      if (restos != null) {
        emit(RestaurantsLoaded(restos: restos));
      } else {
        emit(RestaurantFailure(message: 'echec load-restaurant-byOwner'));
      }
    });
  }
}
