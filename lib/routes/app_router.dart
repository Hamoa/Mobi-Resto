import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:geres/auth/presentation/register_screen.dart';

import '../admin/dashbord_screen.dart';
import '../admin/restaurant/presentation/add_restaurant.dart';
import '../admin/tablebord_screen.dart';
import '../auth/data/models/client_model.dart';
import '../auth/data/models/proprio_model.dart';
import '../app_init_screen.dart';
import '../auth/presentation/login_screen.dart';
import '../client/home_screen.dart';
import '../menu/menus_screen.dart';
import '../onboarding_screen.dart';
import '../personnel/presentation/add_employee_screen.dart';
import '../personnel/presentation/list_employe_screen.dart';
import '../reservation/list_reservations_screen.dart';
import '../stock/stock_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: AppInitRoute.page, initial: true),
        AutoRoute(page: OnboardingRoute.page),
        AutoRoute(page: RegisterRoute.page),
        AutoRoute(page: LoginRoute.page),
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: DashboardRoute.page),
        AutoRoute(page: AddRestaurantRoute.page),
        AutoRoute(page: AddEmployeeRoute.page),
        AutoRoute(page: StockRoute.page),
        AutoRoute(page: TablebordRoute.page),
        AutoRoute(page: MenusRoute.page),
        AutoRoute(page: ListReservationsRoute.page),
        AutoRoute(page: ListEmployeeRoute.page)
      ];
}
//dart run build_runner build --delete-conflicting-outputs 