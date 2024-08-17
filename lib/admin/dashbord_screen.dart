import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geres/auth/data/models/proprio_model.dart';
import 'package:geres/personnel/presentation/list_employe_screen.dart';
import 'package:geres/routes/app_router.dart';
import 'package:geres/shared/theme/app_colors.dart';
import '../auth/data/repository/auth_repository.dart';
import '../shared/locator.dart';

@RoutePage()
class DashboardScreen extends StatefulWidget {
  ProprioModel? user;
  final List<Map<String, String?>> resto;
  int index;
  DashboardScreen(
      {super.key,
      required this.user,
      required this.resto,
      required this.index});

  @override
  State<DashboardScreen> createState() => _DashboarScreenState();
}

class _DashboarScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Dashbord'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            const Text(
                              "Statistiques",
                              style: TextStyle(fontSize: 16),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              "${widget.resto[widget.index]['restaurantName']}",
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      color: Theme.of(context).primaryColor,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(200))),
                        child: GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 40,
                          mainAxisSpacing: 30,
                          children: [
                            itemDashboard(
                                'Réservations', Icons.event, Colors.deepOrange),
                            itemDashboard(
                                'Commandes', Icons.shopping_cart, Colors.green),
                            itemDashboard('Personnels', CupertinoIcons.person_2,
                                Colors.purple),
                            itemDashboard(
                                'Abonnées', Icons.people, Colors.brown),
                            itemDashboard(
                                'Menus', Icons.restaurant_menu, Colors.pink),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20)
                  ],
                ),
              )
            ],
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      height: 70,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image:
                                  AssetImage('assets/images/nobody_male.jpg'))),
                    ),
                  ),
                  Text(widget.user!.fullname.toString())
                ],
              ),
              const Divider(),
              Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.router
                          .push(AddRestaurantRoute(proprioId: widget.user!.id));
                    },
                    child: ListTile(
                      dense: true,
                      leading:
                          const Icon(Icons.event_seat, color: Colors.black),
                      title: const Text(
                        'Gestion restaurants',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.w500),
                      ),
                      titleAlignment: ListTileTitleAlignment.center,
                      trailing: IconButton(
                        onPressed: () {
                          context.router.push(
                              AddRestaurantRoute(proprioId: widget.user!.id));
                        },
                        icon: const Icon(Icons.keyboard_arrow_right_rounded),
                      ),
                    ),
                  ),
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.event_seat, color: Colors.black),
                    title: const Text(
                      'Gestion menus',
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.w500),
                    ),
                    titleAlignment: ListTileTitleAlignment.center,
                    onTap: () {
                      // context.router.pop(context);
                      context.router.push(MenusRoute(
                          idresto: widget.resto[widget.index]['id']));
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.keyboard_arrow_right_rounded),
                      onPressed: () {},
                    ),
                  ),
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.event_seat, color: Colors.black),
                    title: const Text(
                      'Gestion personnel',
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.w500),
                    ),
                    titleAlignment: ListTileTitleAlignment.center,
                    onTap: () {
                      // context.router.pop(context);
                      context.router.push(ListEmployeeRoute(
                          idResto: widget.resto[widget.index]['id']));
                      //context.router.push(AddEmployeeRoute(idResto: widget.resto[widget.index]['id']));
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.keyboard_arrow_right_rounded),
                      onPressed: () {},
                    ),
                  ),
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.event_seat, color: Colors.black),
                    title: const Text(
                      'Paramètres du compte',
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.w500),
                    ),
                    titleAlignment: ListTileTitleAlignment.center,
                    onTap: () {
                      // context.router.pop(context);
                      // context.router.push(const TopProfilRoute());
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.keyboard_arrow_right_rounded),
                      onPressed: () {},
                    ),
                  ),
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.event_seat, color: Colors.black),
                    title: const Text(
                      'Stocks',
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.w500),
                    ),
                    titleAlignment: ListTileTitleAlignment.center,
                    onTap: () {
                      // context.router.pop(context);
                      context.router.push(const StockRoute());
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.keyboard_arrow_right_rounded),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.black),
                    title: const Text(
                      'Déconnexion',
                      style: TextStyle(color: Colors.black),
                    ),
                    onTap: () async {
                      var decon = await getIt.get<AuthRepository>().signOut();
                      if (decon == true) {
                        context.router.replace(const LoginRoute());
                      } else {
                        return null;
                      }
                    },
                  ),
                ],
              )
            ],
          ),
        ),
        bottomSheet: BackButton(
            onPressed: () {
              context.router.pop();
            },
            color: AppColors.white,
            style: ButtonStyle(
              backgroundColor:
                  WidgetStateProperty.all<Color>(AppColors.primary),
              fixedSize: WidgetStateProperty.all<Size>(const Size(350, 50)),
            )));
  }

  itemDashboard(String title, IconData iconData, Color background) => Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  offset: const Offset(0, 5),
                  color: Theme.of(context).primaryColor.withOpacity(.2),
                  spreadRadius: 2,
                  blurRadius: 5)
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: background,
                  shape: BoxShape.circle,
                ),
                child: Icon(iconData, color: Colors.white)),
            const SizedBox(height: 8),
            const Text("8", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text(title.toUpperCase(), style: const TextStyle(fontSize: 14))
          ],
        ),
      );
}
