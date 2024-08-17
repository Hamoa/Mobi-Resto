import '../../../main.dart';
import 'restaurant_model.dart';

class RestaurantRepository {
  Future<RestaurantModel?> saveRestaurant(RestaurantModel restaurant) async {
    try {
      final response = await supabase.from('restaurants').insert([
        {
          'id': restaurant.id,
          'restaurant_name': restaurant.restaurantName,
          'address': restaurant.address,
          'opening_hour': restaurant.openingHour,
          'closing_hour': restaurant.closingHour,
          'lat': restaurant.lat,
          'long': restaurant.long,
          'phone': restaurant.phone,
          'email': restaurant.email,
          'site_web': restaurant.siteWeb,
          'photos': restaurant.photos,
          'description': restaurant.description,
          'id_proprio': restaurant.idProprio,
        }
      ]);

      if (response != null) {
        // Gérer l'erreur de l'enregistrement
        print(
            'Erreur lors de l\'enregistrement du restaurant : ${response.error!.message}');
      } else {
        // Le restaurant a été enregistré avec succès
        print('Restaurant enregistré avec succès !');
      }
    } catch (e) {
      print('$e');
    }
    return null;
  }

  getRestaurantsByOwnerId(String? ownerId) async {
    try {
      final response = await supabase
          .from('restaurants')
          .select('*')
          .eq('id_proprio', ownerId!);
      if (response == null) {
        print("Error: No restaurants found for owner ID: $ownerId");
        return []; // Return empty list on no results
      }

      List<Map<String, String?>> restaurants = [];
      for (int i = 0; i < response.length; i++) {
        restaurants.add({
          "id": response[i]['id'],
          "restaurantName": response[i]['restaurant_name'],
        });
      }
      return restaurants;
    } catch (error) {
      // Gérez les erreurs selon vos besoins
      print('Erreur lors de la récupération des restaurants : $error');
      return [];
    }
  }

  Future<List<RestaurantModel>?> fetchRestaurants() async {
    try {
      final response = await supabase.from('restaurants').select('*');
      if (response == null) {
        print("Error: No restaurants found");
        return []; // Return empty list on no results
      }

      List<RestaurantModel> restaurants = [];
      for (var resto in response) {
        restaurants.add(RestaurantModel.fromJson(resto));
      }
      return restaurants;
    } catch (error) {
      // Gérez les erreurs selon vos besoins
      print('Erreur lors de la récupération des restaurants : $error');
    }
    ;
    return null;
  }
}
