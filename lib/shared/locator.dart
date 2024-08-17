import 'package:dio/dio.dart';
import 'package:geres/admin/restaurant/data/restaurant_repository.dart';
import 'package:geres/admin/restaurant/logic/restaurant_bloc.dart';
import 'package:geres/auth/logic/cubit/auth_cubit.dart';
import 'package:geres/personnel/data/repository/employee_repository.dart';
import 'package:geres/personnel/logic/logic2/bloc/server_bloc.dart';
import 'package:geres/personnel/logic/logic3/bloc/cook_bloc.dart';
import 'package:geres/reservation/logic/reservation_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../auth/data/repository/auth_repository.dart';
import '../menu/data/repository/menu_repository.dart';
import '../menu/logic/bloc/menu_bloc.dart';
import '../personnel/logic/logic1/bloc/manager_bloc.dart';
import '../reservation/data/reservation_repository.dart';
import 'constants/api_constant.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerSingleton<Dio>(Dio());
  getIt.registerSingleton<SupabaseClient>(
    SupabaseClient(
      SUPABASE_URL,
      UPABASE_ANON_KEY,
    ),
  );
  getIt.registerSingleton<AuthRepository>(AuthRepository());
  getIt.registerSingleton<MenuRepository>(MenuRepository());
  getIt.registerSingleton<RestaurantRepository>(RestaurantRepository());
  getIt.registerSingleton<EmployeeRepository>(EmployeeRepository());
  getIt.registerSingleton<ReservationRepository>(ReservationRepository());
  getIt.registerSingleton<ReservationBloc>(ReservationBloc(
      reservationRepository: getIt.get<ReservationRepository>()));
  getIt.registerSingleton<ServerBloc>(
      ServerBloc(employeeRepository: getIt.get<EmployeeRepository>()));
  getIt.registerSingleton<ManagerBloc>(
      ManagerBloc(employeeRepository: getIt.get<EmployeeRepository>()));
  getIt.registerSingleton<CookBloc>(
      CookBloc(employeeRepository: getIt.get<EmployeeRepository>()));
  getIt.registerSingleton<RestaurantBloc>(
      RestaurantBloc(restaurantRepository: getIt.get<RestaurantRepository>()));
  getIt.registerSingleton<MenuBloc>(
      MenuBloc(menuRepository: getIt.get<MenuRepository>()));
  getIt.registerSingleton<AuthCubit>(
      AuthCubit(authRepository: AuthRepository()));
}
