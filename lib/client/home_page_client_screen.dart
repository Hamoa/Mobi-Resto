import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:geres/personnel/presentation/list_employe_screen.dart';

import '../reservation/add_reservation_screen.dart';
import '../shared/theme/app_colors.dart';
import 'widgets/category_widget.dart';
import 'widgets/item_diplay.dart';

class HomePageClientScreen extends StatefulWidget {
  final idCli;
  const HomePageClientScreen({super.key, required this.idCli});

  @override
  State<HomePageClientScreen> createState() => _HomePageClientScreenState();
}

class _HomePageClientScreenState extends State<HomePageClientScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: double.infinity,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    'Emplacement',
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(
                    width: 2,
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 20,
                  )
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.place,
                    size: 20,
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text('Sélectionner')
                ],
              )
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Material(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 152, 222, 255),
              child: InkWell(
                onTap: () {},
                child: Container(
                  height: 40,
                  width: 40,
                  alignment: Alignment.center,
                  child: const Icon(Icons.notifications),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Material(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 152, 222, 255),
              child: Container(
                height: 40,
                width: 40,
                alignment: Alignment.center,
                child: const Icon(Icons.restaurant),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          // For Header parts
          header(),

          // For Body parts
          ItemsDisplay(
            idClient: widget.idCli,
            typeScreen: "home",
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        width: 129,
        child: FloatingActionButton(
          onPressed: () {
            showBottomSheet(context);
          },
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add,
                size: 20,
                weight: 100,
              ),
              Text("Réserver")
            ],
          ),
        ),
      ),
    );
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
        backgroundColor: AppColors.white,
        scrollControlDisabledMaxHeightRatio: 0.7,
        context: context,
        builder: (BuildContext context) {
          return Container(
            color: AppColors.white,
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(4.0),
                  width: 120,
                  decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(20)),
                ),
                SizedBox(
                  height: 5,
                ),
                AddReservationWidget(
                  idClient: widget.idCli,
                ),
              ],
            ),
          );
        });
  }

  Widget header() {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        title(),
        const SizedBox(
          height: 20,
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 19),
          padding: const EdgeInsets.only(right: 2),
          decoration: BoxDecoration(
              color: Colors.green[50], borderRadius: BorderRadius.circular(15)),
          child: const Row(children: [
            Expanded(
                child: TextField(
              decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(top: 12),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      borderSide: BorderSide.none),
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Rechercher la nourriture',
                  hintStyle: TextStyle(color: Colors.black26)),
            ))
          ]),
        ),
        const SizedBox(
          height: 20,
        ),
        const CategoryWidget(),
      ],
    );
  }

  Widget title() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Salut Marie',
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(
            height: 5,
          ),
          Row(
            children: [
              Text(
                "Trouver a manger",
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(
                width: 10,
              ),
              Icon(IconData(
                0x1F60B, // Code de caractère Unicode pour l'emoji "miam"
                fontFamily: 'Emoji', // Facultatif : spécifie une police d'emoji
                fontPackage:
                    'emoji_symbols', // Facultatif : spécifie le package contenant la police d'emoji
              ))
            ],
          )
        ],
      ),
    );
  }
}
