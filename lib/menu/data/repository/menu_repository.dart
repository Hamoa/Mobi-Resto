import 'dart:io';
import 'package:geres/main.dart';
import '../model/menu_model.dart';

class MenuRepository {
  Future<MenuModel?> saveMenu(MenuModel menu) async {
    try {
      var data = {
        'id': menu.id,
        'name_plat': menu.name_plat,
        'description': menu.description,
        'ingredients': menu.ingredients,
        'price': menu.price,
        'image': menu.image,
        'is_available': menu.is_available,
        'id_resto': menu.id_resto,
        'duration': menu.duration,
        'rate': menu.rate,
        'favories': menu.favories,
      };

      var response = await supabase.from('menu').insert(data).single();
    } catch (e) {
      // Gérez les erreurs
      print('$e');
    }
  }

  Future<String?> uploadImage(String menuId, File _selectedImage) async {
    if (_selectedImage != null) {
      final storage = supabase.storage.from('menus');
      final response = await storage.upload(
          '${_selectedImage.hashCode}.jpg', _selectedImage!);
      if (response == null) {
        // Gérer les erreurs d'upload de l'image
        print('Erreur lors de l\'upload de l\'image : ${response}');
        return null;
      } else {
        final imageUrl = storage.getPublicUrl('${_selectedImage.hashCode}.jpg');
        return imageUrl;
      }
    }
    return null;
  }

  Future<List<dynamic>> getMenusByRestoId(String? restoId) async {
    try {
      final response =
          await supabase.from('menu').select('*').eq('id_resto', restoId!);

      List<dynamic> menus = [];
      for (int i = 0; i < response.length; i++) {
        menus.add({
          "id": response[i]['id'],
          "name_plat": response[i]['name_plat'],
          "description": response[i]['description'],
          "price": response[i]['price'],
          "image": response[i]['image'],
          "is_available": response[i]['is_available'],
          "duration": response[i]['duration'],
          "rate": response[i]['rate'],
        });
      }
      print("Objet 1");
      print(menus);
      return menus;
    } catch (e) {
      print('$e');
      return [];
    }
  }

  Future<List<MenuModel>> getAllMenus() async {
    try {
      final response = await supabase.from('menu').select('*');

      if (response == null) {
        print("Error: No menu found for restaurants");
        return []; // Return empty list on no results
      }

      List<MenuModel> menus = [];
      for (var menu in response) {
        menus.add(MenuModel.fromJson(menu));
      }

      print("Objet 1");
      print(menus);

      return menus;
    } catch (e) {
      print('$e');
      return [];
    }
  }

  Future<List<MenuModel>> getFavoriteMenusByClientId(String idClient) async {
    try {
      final response = await supabase
          .from('menu')
          .select('*')
          .contains('favories', [idClient]);

      if (response.isEmpty) {
        print("Error: No favorite menus found for client");
        return []; // Return empty list on no results
      }

      List<MenuModel> menus = [];
      for (var menu in response) {
        menus.add(MenuModel.fromJson(menu));
        print(menus);
      }

      return menus;
    } catch (e) {
      print('$e');
      return [];
    }
  }

  void updateVehicule(MenuModel menu) async {
    try {
      final response = await supabase
          .from('menu')
          .update({'favories': menu.favories}).eq('id', menu.id!);
      print(response);
      //print(MenuModel.fromJson(response));
      // print('Menu mis à jour avec succès.');
    } catch (e) {
      print('Erreur inattendue lors de la mise à jour du menu : $e');
    }
  }
}
