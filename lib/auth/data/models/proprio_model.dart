import 'package:uuid/uuid.dart';

class ProprioModel {
  final String id;
  final String? username;
  final String? fullname;
  final String? adress;
  final String? nbre_restaurants;
  //final DateTime? created_at;
  final String? idUser;

  ProprioModel({
    required this.id,
    required this.username,
    required this.fullname,
    required this.adress,
    required this.nbre_restaurants,
    //required this.created_at,
    required this.idUser,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id.toString(), // Convert Uuid to String
      "username": username,
      "fullname": fullname,
      "adress": adress,
      "nbre_restaurants": nbre_restaurants,
      //"created_at": created_at?.toIso8601String(),
      "user_id": idUser,
    };
  }

  factory ProprioModel.fromJson(Map<String, dynamic> json) {
    return ProprioModel(
      id: json['id'].toString() as String,
      username: json['fullname'] as String?,
      fullname: json['fullname'] as String?,
      adress: json['adress'] as String?,
      nbre_restaurants: json['nbre_restaurants'] as String?,
      //created_at: json['created_at'],
      idUser: json['user_id'] as String?,
    );
  }
}
