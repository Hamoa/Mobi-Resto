import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/menu/add_menu_widget.dart';
import 'package:geres/menu/logic/bloc/menu_bloc.dart';
import '../shared/locator.dart';
import '../shared/theme/app_colors.dart';

@RoutePage()
class MenusScreen extends StatefulWidget {
  final idresto;
  const MenusScreen({super.key, required this.idresto});

  @override
  State<MenusScreen> createState() => _MenusScreenState();
}

class _MenusScreenState extends State<MenusScreen> {
  bool switchValue = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getIt.get<MenuBloc>().add(LoadListMenusByResto(idResto: widget.idresto));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menus'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            BlocBuilder<MenuBloc, MenuState>(
              builder: (context, state) {
                if (state is MenuFailure) {
                  return const Center(
                    child: Text('Erreur dans le chargement'),
                  );
                }
                if (state is MenusLoaded1) {
                  var menuItem = state.menus;
                  print(menuItem!.length);
                  return GridView.builder(
                    shrinkWrap: true,
                    itemCount: menuItem.length,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      mainAxisExtent: 300,
                    ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          // Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //         builder: (context) => DetailPage(food: food)));
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: AppColors.gray, width: 0.5)),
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
                                        borderRadius:
                                            BorderRadius.circular(125),
                                        child: Container(
                                          height: 120,
                                          width: 120,
                                          decoration: BoxDecoration(
                                              image: DecorationImage(
                                            image: NetworkImage(
                                                menuItem[index]['image']),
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
                                    child: Row(
                                      children: [
                                        const Text(
                                          'Nom',
                                          style:
                                              TextStyle(color: Colors.black38),
                                        ),
                                        const Spacer(),
                                        Text(
                                          menuItem[index]['name_plat'],
                                          maxLines: 1,
                                          textAlign: TextAlign.center,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  // const Padding(
                                  //     padding: EdgeInsets.symmetric(
                                  //         horizontal: 15),
                                  //     child: Text(
                                  //       'Restaurant : ',
                                  //       maxLines: 1,
                                  //       textAlign: TextAlign.center,
                                  //       overflow: TextOverflow.ellipsis,
                                  //       style: TextStyle(
                                  //           color: Colors.black12,
                                  //           fontWeight: FontWeight.bold,
                                  //           fontSize: 14),
                                  //     )),
                                  // const SizedBox(
                                  //   height: 2,
                                  // ),
                                  // const Padding(
                                  //   padding:
                                  //       EdgeInsets.symmetric(horizontal: 15),
                                  //   child: Text(
                                  //     'Chop et yamo',
                                  //     maxLines: 1,
                                  //     textAlign: TextAlign.center,
                                  //     overflow: TextOverflow.ellipsis,
                                  //     style: TextStyle(
                                  //         color: Colors.grey,
                                  //         fontWeight: FontWeight.bold,
                                  //         fontSize: 14),
                                  //   ),
                                  // ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: Row(
                                      children: [
                                        const Text(
                                          'prix',
                                          style:
                                              TextStyle(color: Colors.black38),
                                        ),
                                        const Spacer(),
                                        const SizedBox(
                                          width: 4,
                                        ),
                                        Text(
                                          '${menuItem[index]['price']} FCFA',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                              color: Colors.black),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text('Disponible',
                                                style: TextStyle(
                                                    color: Colors.black38)),
                                            const Spacer(),
                                            Switch(
                                              activeColor: AppColors.secondary,
                                              value: menuItem[index]
                                                  ['is_available'] as bool,
                                              onChanged: (value) {
                                                setState(() {
                                                  switchValue = value;
                                                });
                                              },
                                              materialTapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                            ),
                                          ],
                                        ),
                                        //  const Text('Disponible',
                                        //         style: TextStyle(
                                        //             color: Colors.black38)),
                                        //     menuItem[index]['isAvailable']
                                        //                 as bool ==
                                        //             true
                                        //         ? const Text(
                                        //             'oui',
                                        //             style: TextStyle(
                                        //                 color: AppColors
                                        //                     .lightGreen),
                                        //           )
                                        //         : const Text(
                                        //             'non',
                                        //             style: TextStyle(
                                        //                 color: AppColors.red),
                                        //           )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
                if (state is MenuLoading) {
                  return const Center(
                    child: CupertinoActivityIndicator(),
                  );
                }
                return Container();
              },
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showBottomSheet(context);
        },
        child: const Icon(
          Icons.restaurant_menu,
        ),
      ),
    );
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColors.white,
      scrollControlDisabledMaxHeightRatio: 0.97,
      context: context,
      builder: (BuildContext context) {
        return AddMenuWidget(idresto: widget.idresto);
      },
    );
  }
}
