import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:geres/client/widgets/item_diplay.dart';

class ListFavoriteMenus extends StatefulWidget {
  final idClient;
  const ListFavoriteMenus({super.key, required this.idClient});

  @override
  State<ListFavoriteMenus> createState() => _ListFavoriteMenusState();
}

class _ListFavoriteMenusState extends State<ListFavoriteMenus> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
      children: [
        ItemsDisplay(idClient: widget.idClient, typeScreen: "favories")
      ],
    ));
  }
}
