import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/menu/data/model/menu_model.dart';
import 'package:geres/menu/logic/bloc/menu_bloc.dart';
import '../../menu/data/repository/menu_repository.dart';
import '../../shared/locator.dart';
import '../../shared/theme/app_colors.dart';

class ItemsDisplay extends StatefulWidget {
  final idClient;
  final typeScreen;
  const ItemsDisplay(
      {super.key, required this.idClient, required this.typeScreen});

  @override
  State<ItemsDisplay> createState() => _ItemsDisplayState();
}

class _ItemsDisplayState extends State<ItemsDisplay> {
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    if (widget.typeScreen == "home") {
      print("objet 1");
      getIt.get<MenuBloc>().add(LoadAllMenusRequest());
      print("objet 11");
    } else if (widget.typeScreen == "favories") {
      print("objet 2");
      getIt
          .get<MenuBloc>()
          .add(LoadFavoriteMenusByClientId(idClient: widget.idClient));
      print("objet 22");
    } else {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuBloc, MenuState>(
      builder: (context, state) {
        if (state is MenuFailure) {
          return Center(
            child: Container(
                margin:
                    EdgeInsets.only(top: MediaQuery.of(context).size.height) *
                        0.2,
                child:
                    const Text('Veuillez verifier votre connexion internet')),
          );
        }

        if (state is MenuLoading) {
          return Center(
            child: Container(
              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height) *
                  0.2,
              child: const CupertinoActivityIndicator(
                radius: 20,
                animating: true,
                color: AppColors.secondary,
              ),
            ),
          );
        }
        if (widget.typeScreen == "favories") {
          if (state is MenusLoaded1) {
            if (state.menus!.isEmpty) {
              return Center(
                child: Container(
                    margin: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height) *
                        0.2,
                    child: const Text('Pas de menu pour l\'instant')),
              );
            } else {
              print("feu");
              return RefreshIndicator(
                onRefresh: () async {
                  getIt.get<MenuRepository>().getAllMenus();
                },
                child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: state.menus!.length,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    mainAxisExtent: 300,
                  ),
                  itemBuilder: (context, index) {
                    MenuModel food = state.menus![index];
                    print(food);
                    return GestureDetector(
                      onTap: () {
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => DetailPage(food: food)));
                      },
                      child: Container(
                        height: 300,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 15,
                                ),
                                Center(
                                  child: ClipRRect(
                                      borderRadius: BorderRadius.circular(125),
                                      child: Container(
                                        height: 120,
                                        width: 120,
                                        decoration: BoxDecoration(
                                            image: DecorationImage(
                                          image: NetworkImage(food.image!),
                                          fit: BoxFit.cover,
                                        )),
                                      )),
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Text(
                                    food.name_plat!,
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 19),
                                  ),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                const Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15),
                                    child: Text(
                                      'Restaurant : ',
                                      maxLines: 1,
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.black12,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14),
                                    )),
                                const SizedBox(
                                  height: 2,
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Text(
                                    'Chop et yamo',
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${food.duration}',
                                        style: const TextStyle(
                                            color: Colors.black38),
                                      ),
                                      const Spacer(),
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 18,
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        '${food.rate}',
                                        style: const TextStyle(
                                            color: Colors.black38),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text(
                                    '\$${food.price}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 19,
                                        color: Colors.black),
                                  ),
                                )
                              ],
                            ),
                            Padding(
                                padding:
                                    const EdgeInsets.only(left: 125, top: 10),
                                //bouton favoris
                                child: IconButton(
                                    onPressed: () {
                                      print(food.favories!);
                                      if (food.favories!
                                          .contains(widget.idClient)) {
                                        food.favories!.remove(widget.idClient);
                                      } else {
                                        food.favories!.add(widget.idClient);
                                      }
                                      print(food.favories!);

                                      //}
                                      // MenuModel updatedMenu = MenuModel.fromJson(
                                      //     food as );
                                      //print(updatedMenu);
                                      // print(favorites);

                                      // print(food);
                                      getIt
                                          .get<MenuRepository>()
                                          .updateVehicule(food);
                                      setState(() {
                                        getIt.get<MenuBloc>().add(
                                            LoadFavoriteMenusByClientId(
                                                idClient: widget.idClient));
                                      });
                                    },
                                    icon: Icon(
                                      food.favories!.contains(widget
                                              .idClient) // Vérifier si c'est nul, sinon utiliser une liste vide
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: food.favories!
                                              .contains(widget.idClient)
                                          // Vérifier si c'est nul, sinon utiliser une liste vide
                                          ? Colors.red
                                          : Colors.black45,
                                    ))),
                            const Align(
                              alignment: Alignment.bottomRight,
                              child: Material(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                ),
                                child: InkWell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }
          }
        } else if (widget.typeScreen == "home") {
          if (state is MenusLoaded) {
            if (state.menus!.isEmpty) {
              return Center(
                child: Container(
                    margin: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height) *
                        0.2,
                    child: const Text('Pas de menu pour l\'instant')),
              );
            } else {
              return RefreshIndicator(
                onRefresh: () async {
                  getIt.get<MenuRepository>().getAllMenus();
                },
                child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: state.menus!.length,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    mainAxisExtent: 300,
                  ),
                  itemBuilder: (context, index) {
                    var food = state.menus![index];

                    return GestureDetector(
                      onTap: () {
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => DetailPage(food: food)));
                      },
                      child: Container(
                        height: 300,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 15,
                                ),
                                Center(
                                  child: ClipRRect(
                                      borderRadius: BorderRadius.circular(125),
                                      child: Container(
                                        height: 120,
                                        width: 120,
                                        decoration: BoxDecoration(
                                            image: DecorationImage(
                                          image: NetworkImage(food.image!),
                                          fit: BoxFit.cover,
                                        )),
                                      )),
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Text(
                                    food.name_plat!,
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 19),
                                  ),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                const Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15),
                                    child: Text(
                                      'Restaurant : ',
                                      maxLines: 1,
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.black12,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14),
                                    )),
                                const SizedBox(
                                  height: 2,
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Text(
                                    'Chop et yamo',
                                    maxLines: 1,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14),
                                  ),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${food.duration}',
                                        style: const TextStyle(
                                            color: Colors.black38),
                                      ),
                                      const Spacer(),
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 18,
                                      ),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        '${food.rate}',
                                        style: const TextStyle(
                                            color: Colors.black38),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text(
                                    '${food.price.toString()} Fcfa',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color: Colors.black),
                                  ),
                                )
                              ],
                            ),
                            Padding(
                                padding:
                                    const EdgeInsets.only(left: 125, top: 10),
                                //bouton favoris
                                child: IconButton(
                                    onPressed: () {
                                      print(food.favories!);
                                      if (food.favories!
                                          .contains(widget.idClient)) {
                                        food.favories!.remove(widget.idClient);
                                      } else {
                                        food.favories!.add(widget.idClient);
                                      }
                                      print(food.favories!);

                                      //}
                                      // MenuModel updatedMenu = MenuModel.fromJson(
                                      //     food as );
                                      //print(updatedMenu);
                                      // print(favorites);

                                      // print(food);
                                      getIt
                                          .get<MenuRepository>()
                                          .updateVehicule(food);
                                      setState(() {});
                                    },
                                    icon: Icon(
                                      food.favories!.contains(widget
                                              .idClient) // Vérifier si c'est nul, sinon utiliser une liste vide
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: food.favories!
                                              .contains(widget.idClient)
                                          // Vérifier si c'est nul, sinon utiliser une liste vide
                                          ? Colors.red
                                          : Colors.black45,
                                    ))),
                            const Align(
                              alignment: Alignment.bottomRight,
                              child: Material(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                ),
                                child: InkWell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }
          }
        }

        return Container();
      },
    );
  }
}
