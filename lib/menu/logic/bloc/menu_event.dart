part of 'menu_bloc.dart';

abstract class MenuEvent {
  const MenuEvent();

  // @override
  // List<Object> get props => [];
}

class AddMenuRequest extends MenuEvent {
  final MenuModel men;

  AddMenuRequest({required this.men});
}

class LoadListMenusByResto extends MenuEvent {
  final String idResto;

  LoadListMenusByResto({required this.idResto});
}

class LoadFavoriteMenusByClientId extends MenuEvent {
  final String idClient;

  LoadFavoriteMenusByClientId({required this.idClient});
}

class LoadAllMenusRequest extends MenuEvent {
  LoadAllMenusRequest();
}
