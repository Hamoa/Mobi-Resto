import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geres/routes/app_router.dart';
import 'package:geres/shared/locator.dart';

import '../auth/data/repository/auth_repository.dart';

class DrawerWidget extends StatefulWidget {
  final idClient;
  const DrawerWidget({super.key, required this.idClient});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 70,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.settings,
                        size: 70,
                      ),
                    ),
                    const Text(
                      "Réglages",
                      style: TextStyle(color: Colors.black, fontSize: 20),
                    )
                  ],
                ),
              ),
              draw_list(),
            ],
          ),
        ),
      ),
    );
  }

  Widget draw_list() {
    return Container(
        padding: const EdgeInsets.only(
          top: 10,
        ),
        child: Column(
          children: [
            ListTile(
              dense: true,
              leading: const Icon(Icons.person, color: Colors.black),
              title: const Text(
                'Informtions personnelles',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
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
                'Mes réservations',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
              ),
              titleAlignment: ListTileTitleAlignment.center,
              onTap: () {
                // context.router.pop(context);
                context.router
                    .push(ListReservationsRoute(idClient: widget.idClient));
              },
              trailing: IconButton(
                icon: const Icon(Icons.keyboard_arrow_right_rounded),
                onPressed: () {},
              ),
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.favorite, color: Colors.black),
              title: const Text(
                'Mes commandes',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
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
              leading:
                  const Icon(Icons.notifications_active, color: Colors.black),
              title: const Text(
                'Obtenir notifications',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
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
              leading: const Icon(Icons.list_alt, color: Colors.black),
              title: const Text(
                'Notifications',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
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
              leading: const Icon(Icons.wordpress, color: Colors.black),
              title: const Text(
                'Langue',
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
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
                  context.router.push(const LoginRoute());
                } else {
                  return null;
                }
              },
            ),
          ],
        ));
  }
}
