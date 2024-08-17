part of 'menu_bloc.dart';

@immutable
abstract class MenuState {}

class MenuInitial extends MenuState {}

class MenuFailure extends MenuState {
  final String message;
  MenuFailure({required this.message});

  @override
  List<Object> get props => [message];
}

class MenuLoading extends MenuState {}

class MenuSuccess extends MenuState {}

class MenusLoaded extends MenuState {
  final List<MenuModel>? menus;
  MenusLoaded({required this.menus});

  @override
  List<Object> get props => [menus!];
}

class MenusLoaded1 extends MenuState {
  final List<dynamic>? menus;
  MenusLoaded1({required this.menus});

  @override
  List<Object> get props => [menus!];
}

class MenusLoaded2 extends MenuState {
  final List<dynamic>? menus;
  MenusLoaded2({required this.menus});

  @override
  List<Object> get props => [menus!];
}
