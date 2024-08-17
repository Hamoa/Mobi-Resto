// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
  // ignore: unused_element
  _$AppRouter({super.navigatorKey});

  @override
  final Map<String, PageFactory> pagesMap = {
    AddEmployeeRoute.name: (routeData) {
      final args = routeData.argsAs<AddEmployeeRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: AddEmployeeScreen(
          key: args.key,
          idResto: args.idResto,
        ),
      );
    },
    AddRestaurantRoute.name: (routeData) {
      final args = routeData.argsAs<AddRestaurantRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: AddRestaurantScreen(
          key: args.key,
          proprioId: args.proprioId,
        ),
      );
    },
    AppInitRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const AppInitScreen(),
      );
    },
    DashboardRoute.name: (routeData) {
      final args = routeData.argsAs<DashboardRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: DashboardScreen(
          key: args.key,
          user: args.user,
          resto: args.resto,
          index: args.index,
        ),
      );
    },
    HomeRoute.name: (routeData) {
      final args = routeData.argsAs<HomeRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: HomeScreen(
          key: args.key,
          user: args.user,
        ),
      );
    },
    ListEmployeeRoute.name: (routeData) {
      final args = routeData.argsAs<ListEmployeeRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ListEmployeeScreen(
          key: args.key,
          idResto: args.idResto,
        ),
      );
    },
    ListReservationsRoute.name: (routeData) {
      final args = routeData.argsAs<ListReservationsRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: ListReservationsScreen(
          key: args.key,
          idClient: args.idClient,
        ),
      );
    },
    LoginRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const LoginScreen(),
      );
    },
    MenusRoute.name: (routeData) {
      final args = routeData.argsAs<MenusRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: MenusScreen(
          key: args.key,
          idresto: args.idresto,
        ),
      );
    },
    OnboardingRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const OnboardingScreen(),
      );
    },
    RegisterRoute.name: (routeData) {
      final args = routeData.argsAs<RegisterRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: RegisterScreen(
          key: args.key,
          role: args.role,
        ),
      );
    },
    StockRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const StockScreen(),
      );
    },
    TablebordRoute.name: (routeData) {
      final args = routeData.argsAs<TablebordRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: TablebordScreen(
          key: args.key,
          user: args.user,
        ),
      );
    },
  };
}

/// generated route for
/// [AddEmployeeScreen]
class AddEmployeeRoute extends PageRouteInfo<AddEmployeeRouteArgs> {
  AddEmployeeRoute({
    Key? key,
    required dynamic idResto,
    List<PageRouteInfo>? children,
  }) : super(
          AddEmployeeRoute.name,
          args: AddEmployeeRouteArgs(
            key: key,
            idResto: idResto,
          ),
          initialChildren: children,
        );

  static const String name = 'AddEmployeeRoute';

  static const PageInfo<AddEmployeeRouteArgs> page =
      PageInfo<AddEmployeeRouteArgs>(name);
}

class AddEmployeeRouteArgs {
  const AddEmployeeRouteArgs({
    this.key,
    required this.idResto,
  });

  final Key? key;

  final dynamic idResto;

  @override
  String toString() {
    return 'AddEmployeeRouteArgs{key: $key, idResto: $idResto}';
  }
}

/// generated route for
/// [AddRestaurantScreen]
class AddRestaurantRoute extends PageRouteInfo<AddRestaurantRouteArgs> {
  AddRestaurantRoute({
    Key? key,
    required dynamic proprioId,
    List<PageRouteInfo>? children,
  }) : super(
          AddRestaurantRoute.name,
          args: AddRestaurantRouteArgs(
            key: key,
            proprioId: proprioId,
          ),
          initialChildren: children,
        );

  static const String name = 'AddRestaurantRoute';

  static const PageInfo<AddRestaurantRouteArgs> page =
      PageInfo<AddRestaurantRouteArgs>(name);
}

class AddRestaurantRouteArgs {
  const AddRestaurantRouteArgs({
    this.key,
    required this.proprioId,
  });

  final Key? key;

  final dynamic proprioId;

  @override
  String toString() {
    return 'AddRestaurantRouteArgs{key: $key, proprioId: $proprioId}';
  }
}

/// generated route for
/// [AppInitScreen]
class AppInitRoute extends PageRouteInfo<void> {
  const AppInitRoute({List<PageRouteInfo>? children})
      : super(
          AppInitRoute.name,
          initialChildren: children,
        );

  static const String name = 'AppInitRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [DashboardScreen]
class DashboardRoute extends PageRouteInfo<DashboardRouteArgs> {
  DashboardRoute({
    Key? key,
    required ProprioModel? user,
    required List<Map<String, String?>> resto,
    required int index,
    List<PageRouteInfo>? children,
  }) : super(
          DashboardRoute.name,
          args: DashboardRouteArgs(
            key: key,
            user: user,
            resto: resto,
            index: index,
          ),
          initialChildren: children,
        );

  static const String name = 'DashboardRoute';

  static const PageInfo<DashboardRouteArgs> page =
      PageInfo<DashboardRouteArgs>(name);
}

class DashboardRouteArgs {
  const DashboardRouteArgs({
    this.key,
    required this.user,
    required this.resto,
    required this.index,
  });

  final Key? key;

  final ProprioModel? user;

  final List<Map<String, String?>> resto;

  final int index;

  @override
  String toString() {
    return 'DashboardRouteArgs{key: $key, user: $user, resto: $resto, index: $index}';
  }
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<HomeRouteArgs> {
  HomeRoute({
    Key? key,
    required ClientModel? user,
    List<PageRouteInfo>? children,
  }) : super(
          HomeRoute.name,
          args: HomeRouteArgs(
            key: key,
            user: user,
          ),
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static const PageInfo<HomeRouteArgs> page = PageInfo<HomeRouteArgs>(name);
}

class HomeRouteArgs {
  const HomeRouteArgs({
    this.key,
    required this.user,
  });

  final Key? key;

  final ClientModel? user;

  @override
  String toString() {
    return 'HomeRouteArgs{key: $key, user: $user}';
  }
}

/// generated route for
/// [ListEmployeeScreen]
class ListEmployeeRoute extends PageRouteInfo<ListEmployeeRouteArgs> {
  ListEmployeeRoute({
    Key? key,
    required dynamic idResto,
    List<PageRouteInfo>? children,
  }) : super(
          ListEmployeeRoute.name,
          args: ListEmployeeRouteArgs(
            key: key,
            idResto: idResto,
          ),
          initialChildren: children,
        );

  static const String name = 'ListEmployeeRoute';

  static const PageInfo<ListEmployeeRouteArgs> page =
      PageInfo<ListEmployeeRouteArgs>(name);
}

class ListEmployeeRouteArgs {
  const ListEmployeeRouteArgs({
    this.key,
    required this.idResto,
  });

  final Key? key;

  final dynamic idResto;

  @override
  String toString() {
    return 'ListEmployeeRouteArgs{key: $key, idResto: $idResto}';
  }
}

/// generated route for
/// [ListReservationsScreen]
class ListReservationsRoute extends PageRouteInfo<ListReservationsRouteArgs> {
  ListReservationsRoute({
    Key? key,
    required dynamic idClient,
    List<PageRouteInfo>? children,
  }) : super(
          ListReservationsRoute.name,
          args: ListReservationsRouteArgs(
            key: key,
            idClient: idClient,
          ),
          initialChildren: children,
        );

  static const String name = 'ListReservationsRoute';

  static const PageInfo<ListReservationsRouteArgs> page =
      PageInfo<ListReservationsRouteArgs>(name);
}

class ListReservationsRouteArgs {
  const ListReservationsRouteArgs({
    this.key,
    required this.idClient,
  });

  final Key? key;

  final dynamic idClient;

  @override
  String toString() {
    return 'ListReservationsRouteArgs{key: $key, idClient: $idClient}';
  }
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [MenusScreen]
class MenusRoute extends PageRouteInfo<MenusRouteArgs> {
  MenusRoute({
    Key? key,
    required dynamic idresto,
    List<PageRouteInfo>? children,
  }) : super(
          MenusRoute.name,
          args: MenusRouteArgs(
            key: key,
            idresto: idresto,
          ),
          initialChildren: children,
        );

  static const String name = 'MenusRoute';

  static const PageInfo<MenusRouteArgs> page = PageInfo<MenusRouteArgs>(name);
}

class MenusRouteArgs {
  const MenusRouteArgs({
    this.key,
    required this.idresto,
  });

  final Key? key;

  final dynamic idresto;

  @override
  String toString() {
    return 'MenusRouteArgs{key: $key, idresto: $idresto}';
  }
}

/// generated route for
/// [OnboardingScreen]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<RegisterRouteArgs> {
  RegisterRoute({
    Key? key,
    required dynamic role,
    List<PageRouteInfo>? children,
  }) : super(
          RegisterRoute.name,
          args: RegisterRouteArgs(
            key: key,
            role: role,
          ),
          initialChildren: children,
        );

  static const String name = 'RegisterRoute';

  static const PageInfo<RegisterRouteArgs> page =
      PageInfo<RegisterRouteArgs>(name);
}

class RegisterRouteArgs {
  const RegisterRouteArgs({
    this.key,
    required this.role,
  });

  final Key? key;

  final dynamic role;

  @override
  String toString() {
    return 'RegisterRouteArgs{key: $key, role: $role}';
  }
}

/// generated route for
/// [StockScreen]
class StockRoute extends PageRouteInfo<void> {
  const StockRoute({List<PageRouteInfo>? children})
      : super(
          StockRoute.name,
          initialChildren: children,
        );

  static const String name = 'StockRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [TablebordScreen]
class TablebordRoute extends PageRouteInfo<TablebordRouteArgs> {
  TablebordRoute({
    Key? key,
    required ProprioModel? user,
    List<PageRouteInfo>? children,
  }) : super(
          TablebordRoute.name,
          args: TablebordRouteArgs(
            key: key,
            user: user,
          ),
          initialChildren: children,
        );

  static const String name = 'TablebordRoute';

  static const PageInfo<TablebordRouteArgs> page =
      PageInfo<TablebordRouteArgs>(name);
}

class TablebordRouteArgs {
  const TablebordRouteArgs({
    this.key,
    required this.user,
  });

  final Key? key;

  final ProprioModel? user;

  @override
  String toString() {
    return 'TablebordRouteArgs{key: $key, user: $user}';
  }
}
