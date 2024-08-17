import 'package:auto_route/auto_route.dart';
import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:geres/client/favorite/favoris_screen.dart';
import 'package:geres/client/home_page_client_screen.dart';

import '../auth/data/models/client_model.dart';
import '../shared/widgets/map_widget.dart';
import 'profile_screen.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  final ClientModel? user;
  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeClientScreenState();
}

class _HomeClientScreenState extends State<HomeScreen> {
  int _currentPage = 0;
  final _pageController = PageController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print(widget.user!.firstname);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          HomePageClientScreen(
            idCli: widget.user!.id,
          ),
          FavoriteScreen(
            idClient: widget.user!.id,
          ),
          MapSample(),
          ProfileScreen(
            cli: widget.user,
          ),
        ],
        onPageChanged: (index) {
          // Use a better state management solution
          // setState is used for simplicity
          setState(() => _currentPage = index);
        },
      ),
      bottomNavigationBar: BottomBar(
        selectedIndex: _currentPage,
        onTap: (int index) {
          _pageController.jumpToPage(index);
          setState(() => _currentPage = index);
        },
        items: <BottomBarItem>[
          const BottomBarItem(
            icon: Icon(Icons.home),
            title: Text('Accueil'),
            activeColor: Colors.blue,
          ),
          const BottomBarItem(
            icon: Icon(Icons.favorite),
            title: Text('Favoris'),
            activeColor: Colors.red,
          ),
          BottomBarItem(
            icon: const Icon(Icons.search),
            title: const Text('Rechercher'),
            activeColor: Colors.greenAccent.shade700,
          ),
          const BottomBarItem(
            icon: Icon(Icons.settings),
            title: Text('Profile'),
            activeColor: Colors.orange,
          ),
        ],
      ),
    );
  }
}
