import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class UserRegisterModel {
  final String id;
  final String email;
  final String password;
  final String role;

  UserRegisterModel({
    required this.id,
    required this.email,
    required this.password,
    required this.role,
  });

  factory UserRegisterModel.fromJson(Map<String, dynamic> json) {
    return UserRegisterModel(
      id: json['user_id'],
      email: json['email'],
      password: json['password'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "user_id": id,
      "email": email,
      "password": password,
      // "country": email,
      "role": role,
    };
  }

  factory UserRegisterModel.fromMap(Map<String, dynamic> map) {
    return UserRegisterModel(
      id: map['id'],
      email: map['email'],
      password: map['password'],
      role: map['role'],
    );
  }
}
