import 'package:flutter/material.dart';
import 'package:geres/auth/data/models/user_register_model.dart';

@immutable
sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserRegisterModel user;

  const AuthSuccess(this.user);
}

class AuthSuccessRegister extends AuthState {
  final String messageSucces;

  const AuthSuccessRegister(this.messageSucces);
}

class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);
}
