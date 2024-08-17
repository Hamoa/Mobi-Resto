import 'package:bloc/bloc.dart';
import 'package:geres/personnel/data/models/cook_model.dart';
import 'package:geres/personnel/data/models/server_model.dart';

import '../../../personnel/data/models/manager_model.dart';
import '../../data/repository/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  AuthCubit({required this.authRepository}) : super(AuthInitial());

  Future<void> signUp({
    required String email,
    required String password,
    required String role,
    required String? firstname,
    required String? lastname,
    required String? phone,
    required String? adress,
    required String? fullname,
    required String? username,
    required ManagerModel? manag,
    required CookModel? cook,
    required ServerModel? server,
  }) async {
    try {
      emit(AuthLoading());
      var user = await authRepository.signUp(
        email: email,
        password: password,
        role: role,
        firstname: firstname ?? '',
        lastname: lastname ?? '',
        phone: phone ?? '',
        adress: adress ?? '',
        username: username ?? '',
        fullname: fullname ?? '',
        manag: manag ?? null,
        cook: cook ?? null,
        serveur: server ?? null,
      );

      emit(const AuthSuccessRegister(
          'Succès dans l\'enregistrement de l\'employée'));
    } catch (e) {
      emit(AuthFailure('$e'));
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    try {
      emit(AuthLoading());
      final user =
          await authRepository.signIn(email: email, password: password);
      if (user != null) {
        emit(AuthSuccess(user));
      } else {
        emit(const AuthFailure('Sign-in failed'));
      }
    } catch (e) {
      emit(AuthFailure('$e'));
    }
  }
}
