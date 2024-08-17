import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:geres/menu/data/repository/menu_repository.dart';

import '../../data/model/menu_model.dart';

part 'menu_event.dart';
part 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final MenuRepository menuRepository;
  MenuBloc({required this.menuRepository}) : super(MenuInitial()) {
    on<AddMenuRequest>((event, emit) async {
      // TODO: implement event handler
      emit(MenuLoading());

      try {
        await menuRepository.saveMenu(event.men);
        emit(MenuSuccess());
      } catch (e) {
        emit(MenuFailure(message: 'echec add-menu'));
      }
    });

    on<LoadListMenusByResto>((event, emit) async {
      // TODO: implement event handler
      emit(MenuLoading());
      var listmenus = await menuRepository.getMenusByRestoId(event.idResto);
      print("objet 2");
      print(listmenus);
      if (listmenus != null) {
        emit(MenusLoaded1(menus: listmenus));
      } else {
        emit(MenuFailure(message: 'echec Laod-menus'));
      }
    });

    on<LoadFavoriteMenusByClientId>((event, emit) async {
      // TODO: implement event handler
      emit(MenuLoading());
      var listmenus =
          await menuRepository.getFavoriteMenusByClientId(event.idClient);
      print("objet 2");
      print(listmenus);
      if (listmenus != null) {
        emit(MenusLoaded1(menus: listmenus));
      } else {
        emit(MenuFailure(message: 'echec Laod-menus'));
      }
    });

    on<LoadAllMenusRequest>((event, emit) async {
      // TODO: implement event handler
      emit(MenuLoading());
      var listmenus = await menuRepository.getAllMenus();
      print(listmenus);
      if (listmenus != null) {
        emit(MenusLoaded(menus: listmenus));
      } else {
        emit(MenuFailure(message: 'echec Laod-menus'));
      }
    });
  }
}
