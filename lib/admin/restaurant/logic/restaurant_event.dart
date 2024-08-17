part of 'restaurant_bloc.dart';

abstract class RestaurantEvent {
  const RestaurantEvent();

  // @override
  // List<Object> get props => [];
}

class AddRestaurant extends RestaurantEvent {
  RestaurantModel res;

  AddRestaurant({required this.res});
}

class LoadRestaurantByOwner extends RestaurantEvent {
  String idProprio;
  LoadRestaurantByOwner({required this.idProprio});
}
