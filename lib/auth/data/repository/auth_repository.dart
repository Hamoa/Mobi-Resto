import 'dart:math';

import 'package:geres/auth/data/models/proprio_model.dart';
import 'package:geres/auth/data/models/user_register_model.dart';
import 'package:geres/personnel/data/models/server_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../main.dart';
import '../../../personnel/data/models/cook_model.dart';
import '../../../personnel/data/models/manager_model.dart';
import '../models/client_model.dart';
import '../models/role.dart';

class AuthRepository {
  Future<dynamic> signUp({
    required String email,
    required String password,
    required String role,
    required String? firstname,
    required String? lastname,
    required String? phone,
    required String? adress,
    required String? username,
    required String? fullname,
    required ManagerModel? manag,
    required CookModel? cook,
    required ServerModel? serveur,
  }) async {
    try {
      dynamic userData;

      final response = await supabase.auth.signUp(
        email: email,
        password: role == 'server' || role == 'cuisinier' || role == 'manager'
            ? generateRandomPassword()
            : password,
      );
      if (response.user != null) {
        final user = UserRegisterModel(
          id: response.user!.id,
          email: email,
          password: role == 'server' || role == 'cuisinier' || role == 'manager'
              ? generateRandomPassword()
              : password,
          role: role,
        );
        // Sauvegarder l'utilisateur dans la base de données Supabase
        await supabase.from('users').insert(user.toMap());
        if (user.role == Role.client.name) {
          print(firstname! + ' ' + lastname! + ' ' + phone! + ' ' + user.id);
          final client =
              await createClient(firstname, lastname, phone, user.id);
          userData = client;
        } else if (role == Role.proprietaire.name) {
          print("1");
          final proprio =
              await createProprio(username!, fullname!, adress!, user.id);
          userData = proprio;
          print("2");
        } else if (role == 'server') {
          final server =
              await createServer(serveur!.copyWith(idUser: response.user!.id));
          userData = server;
        } else if (role == 'cuisinier') {
          final cuisinier =
              await createCook(cook!.copyWith(idUser: response.user!.id));
          userData = cuisinier;
        } else if (role == 'manager') {
          final manager =
              await createManager(manag!.copyWith(idUser: response.user!.id));
          userData = manager;
        }
        print(userData.toString());
        return userData;
      }
      return null;
    } catch (e) {
      // Handle sign-up error
      print(e.toString());
    }
  }

  Future<UserRegisterModel?> signIn(
      {required String email, required String password}) async {
    try {
      print("1");
      var res = await supabase.auth
          .signInWithPassword(email: email, password: password);
      print("2");
      if (res.user != null) {
        return await getCurrentUser();
      }
      return null;
    } on AuthException catch (e) {
      print(e.message);
    }
  }

  Future<bool?> signOut() async {
    try {
      await supabase.auth.signOut();
      return true;
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

  Future<UserRegisterModel?> getCurrentUser() async {
    try {
      final user = supabase.auth.currentUser;
      if (user != null) {
        final userRecord = await supabase
            .from('users')
            .select('*')
            .eq('user_id', user.id)
            .single();
        print(userRecord);
        return UserRegisterModel.fromJson(userRecord);
      }
      return null;
    } catch (e) {
      // Handle error
      rethrow;
    }
  }

  Future<ProprioModel?> getProprioById(UserRegisterModel user) async {
    try {
      final userRecord = await supabase
          .from("proprietaires")
          .select('*')
          .eq('user_id', user.id)
          .single();
      return ProprioModel.fromJson(userRecord);
    } catch (e) {
      print('$e');
    }
  }

  Future<ClientModel?> getClientById(UserRegisterModel user) async {
    try {
      final userRecord = await supabase
          .from("clients")
          .select('*')
          .eq('id_user', user.id)
          .single();
      print(userRecord);
      //print(ClientModel.fromJson(userRecord));
      return ClientModel.fromJson(userRecord);
    } catch (e) {
      print('$e');
    }
  }

  Future<ProprioModel?> getUserByRole(UserRegisterModel user) async {
    try {
      final userRecord = await supabase
          .from("proprietaires")
          .select('*')
          .eq('user_id', user.id)
          .single();
      return ProprioModel.fromJson(userRecord);
    } catch (e) {
      print('$e');
    }
  }

  // Future<Object?> getUserByRole(UserRegisterModel user) async {
  //   try {
  //     final String tableName =
  //         user.role == Role.client.name ? 'clients' : 'proprietaires';
  //     final userRecord = await supabase
  //         .from(tableName)
  //         .select('*')
  //         .eq(user.role == Role.client.name ? 'id_user' : 'user_id', user.id)
  //         .single();

  //     if (userRecord == null) return null;

  //     // Use appropriate model based on role
  //     if (user.role == Role.client.name) {
  //       return ClientModel.fromJson(userRecord);
  //     } else if (user.role == Role.proprietaire.name) {
  //       return ProprioModel.fromJson(userRecord);
  //     } else {
  //       throw Exception(
  //           'Unexpected user role: ${user.role}'); // Handle unexpected roles
  //     }
  //   } catch (error) {
  //     // Handle errors more comprehensively
  //     print('Error fetching user data: $error');
  //   }
  // }

  //manage users
  Future<ClientModel?> createClient(
      String firstname, String lastname, String phone, String userId) async {
    final uuid = const Uuid().v1();
    try {
      final client = ClientModel(
        id: uuid.toString(),
        firstname: firstname,
        lastname: lastname,
        phone: phone,
        idUser: userId,
      );
      // Sauvegarder le client dans la base de données Supabase
      final response = await supabase.from('clients').insert(client.toMap());
      if (response.data != null) {
        return ClientModel.fromJson(response.data.first);
      }
      return null;
    } catch (e) {
      // Handle client creation error
      print(e.toString());
    }
    return null;
  }

  Future<ProprioModel?> createProprio(
      String username, String fullname, String adress, String userId) async {
    final uuid = const Uuid().v1();
    try {
      final prorio = ProprioModel(
        id: uuid.toString(),
        username: username,
        fullname: fullname,
        adress: adress,
        nbre_restaurants: null,
        //created_at: DateTime.timestamp(),
        idUser: userId,
      );
      // Sauvegarder le client dans la base de données Supabase
      print(prorio.toMap());
      final response =
          await supabase.from('proprietaires').insert(prorio.toMap());
      if (response.data != null) {
        return ProprioModel.fromJson(response.data.first);
      }
      return null;
    } catch (e) {
      // Handle client creation error
      print(e.toString());
    }
    return null;
  }

  Future<ManagerModel?> createManager(ManagerModel manager) async {
    final uuid = const Uuid().v1();
    try {
      // Sauvegarder le manager dans la base de données Supabase
      print(manager.toMap());
      final response = await supabase.from('managers').insert(manager.toMap());
      print(response);
      if (response != null) {
        return ManagerModel.fromJson(response);
      }
      return null;
    } catch (e) {
      // Handle client creation error
      print(e.toString());
    }
    return null;
  }

  Future<ServerModel?> createServer(ServerModel server) async {
    final uuid = const Uuid().v1();
    try {
      // Sauvegarder le client dans la base de données Supabase
      print(server.toMap());
      final response = await supabase.from('serveurs').insert(server.toMap());
      print(response);
      if (response != null) {
        return ServerModel.fromJson(response);
      }
      return null;
    } catch (e) {
      // Handle client creation error
      print(e.toString());
    }
    return null;
  }

  Future<CookModel?> createCook(CookModel cook) async {
    final uuid = const Uuid().v1();
    try {
      // Sauvegarder le client dans la base de données Supabase
      print(cook.toMap());
      final response = await supabase.from('cooks').insert(cook.toMap());
      print(response);
      if (response != null) {
        return CookModel.fromJson(response);
      }
      return null;
    } catch (e) {
      // Handle client creation error
      print(e.toString());
    }
    return null;
  }

  String generateRandomPassword() {
    Random random = Random();
    String chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    String password = '';

    for (int i = 0; i < 7; i++) {
      int randomIndex = random.nextInt(chars.length);
      password += chars[randomIndex];
    }
    ;
    print(password);
    return password;
  }
}
