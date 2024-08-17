import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/admin/restaurant/logic/restaurant_bloc.dart';
import 'package:geres/personnel/logic/logic1/bloc/manager_bloc.dart';
import 'package:geres/personnel/logic/logic2/bloc/server_bloc.dart';
import 'package:geres/personnel/logic/logic3/bloc/cook_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth/logic/cubit/auth_cubit.dart';
import 'menu/logic/bloc/menu_bloc.dart';
import 'reservation/logic/reservation_bloc.dart';
import 'shared/constants/api_constant.dart';
import 'routes/app_router.dart';
import 'shared/locator.dart';
import 'shared/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SUPABASE_URL,
    anonKey: UPABASE_ANON_KEY,
  );
  setupLocator();
  runApp(MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final _appRouter = AppRouter();
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => getIt.get<AuthCubit>(),
        ),
        BlocProvider<RestaurantBloc>(
            create: (BuildContext context) => getIt.get<RestaurantBloc>()),
        BlocProvider<MenuBloc>(
            create: (BuildContext context) => getIt.get<MenuBloc>()),
        BlocProvider<ReservationBloc>(
            create: (BuildContext context) => getIt.get<ReservationBloc>()),
        BlocProvider<ServerBloc>(
            create: (BuildContext context) => getIt.get<ServerBloc>()),
        BlocProvider<ManagerBloc>(
            create: (BuildContext context) => getIt.get<ManagerBloc>()),
        BlocProvider<CookBloc>(
            create: (BuildContext context) => getIt.get<CookBloc>()),
      ],
      child: MaterialApp.router(
        title: 'Geres',
        theme: AppTheme.light(),
        debugShowCheckedModeBanner: false,
        routerConfig: _appRouter.config(),
      ),
    );
  }
}
