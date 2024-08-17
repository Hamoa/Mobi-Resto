part of 'restaurant_bloc.dart';

@immutable
abstract class RestaurantState {}

class RestaurantInitial extends RestaurantState {}

class RestaurantFailure extends RestaurantState {
  final String message;
  RestaurantFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class RestaurantLoading extends RestaurantState {}

class RestaurantSuccess extends RestaurantState {
  final RestaurantModel resto;
  RestaurantSuccess({required this.resto});
}

class RestaurantsLoaded extends RestaurantState {
  final List<Map<String, String?>> restos;
  RestaurantsLoaded({required this.restos});

  @override
  List<Object> get props => [restos];
}
