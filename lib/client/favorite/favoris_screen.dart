import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geres/client/favorite/list_restaurant_screen.dart';
import 'package:geres/menu/menus_screen.dart';

import '../../menu/list_favorite_menus.dart';

class FavoriteScreen extends StatefulWidget {
  final idClient;
  const FavoriteScreen({super.key, required this.idClient});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen>
    with TickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = new TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mes favoris',
          style: TextStyle(fontSize: 18),
        ),
        centerTitle: true,
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(25.0),
            child: TabBar(controller: tabController, tabs: const [
              Tab(child: Text('Menu')),
              Tab(child: Text('Restaurant'))
            ])),
      ),
      body: TabBarView(controller: tabController, children: [
        ListFavoriteMenus(
          idClient: widget.idClient,
        ),
        const ListRestaurantScreen()
      ]),
    );
  }
}
