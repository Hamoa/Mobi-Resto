import 'package:geres/main.dart';
import 'package:geres/personnel/data/models/cook_model.dart';

import '../models/manager_model.dart';
import '../models/server_model.dart';

class EmployeeRepository {
  Future<List<ServerModel>> fetchServersByRestoId(String restaurantId) async {
    final response =
        await supabase.from('serveurs').select().eq('id_resto', restaurantId);

    if (response == null) {
      print("Error");
    }

    final servers = response as List<dynamic>;
    return servers.map((json) => ServerModel.fromJson(json)).toList();
  }

  Future<List<ManagerModel>> fetchManagersByRestoId(String restaurantId) async {
    final response =
        await supabase.from('managers').select().eq('id_resto', restaurantId);

    if (response == null) {
      print("Error");
    }

    final managers = response as List<dynamic>;
    return managers.map((json) => ManagerModel.fromJson(json)).toList();
  }

  Future<List<CookModel>> fetchCooksByRestoId(String restaurantId) async {
    final response =
        await supabase.from('cooks').select().eq('id_resto', restaurantId);

    if (response == null) {
      print("Error");
    }

    final cooks = response as List<dynamic>;
    return cooks.map((json) => CookModel.fromJson(json)).toList();
  }
}
