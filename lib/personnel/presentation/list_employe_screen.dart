import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geres/personnel/logic/logic1/bloc/manager_bloc.dart';
import 'package:geres/personnel/logic/logic2/bloc/server_bloc.dart';
import 'package:geres/personnel/logic/logic3/bloc/cook_bloc.dart';
import 'package:geres/personnel/presentation/staff_details_screen.dart';
import 'package:geres/routes/app_router.dart';
import 'package:geres/shared/locator.dart';

import '../../shared/theme/app_colors.dart';

@RoutePage()
class ListEmployeeScreen extends StatefulWidget {
  final idResto;
  const ListEmployeeScreen({super.key, required this.idResto});

  @override
  State<ListEmployeeScreen> createState() => _ListEmployeeScreenState();
}

class _ListEmployeeScreenState extends State<ListEmployeeScreen> {
  bool? isChecked = false;
  final bool newbool = false;
  final String initialValue = '';

  int selectedIndex = -1;
  bool isGerant = false;
  bool isServer = false;
  bool isCookr = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste du personnel'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
              padding: const EdgeInsets.all(8.0),
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                  color: AppColors.variantGray,
                  borderRadius: BorderRadius.circular(10)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 0;
                          isGerant = true;
                          isServer = false;
                          isCookr = false;
                        });
                        getIt.get<ManagerBloc>().add(
                            LoadListManagersByResto(idResto: widget.idResto));
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: selectedIndex == 0
                              ? AppColors.primary
                              : AppColors.skyBlue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Gérant',
                          style: TextStyle(
                              color: selectedIndex == 0
                                  ? AppColors.white
                                  : AppColors.primary),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 1;
                          isGerant = false;
                          isServer = true;
                          isCookr = false;
                        });
                        getIt.get<ServerBloc>().add(
                            LoadListServersByResto(idResto: widget.idResto));
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: selectedIndex == 1
                              ? AppColors.primary
                              : AppColors.skyBlue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Serveur',
                          style: TextStyle(
                              color: selectedIndex == 1
                                  ? AppColors.white
                                  : AppColors.primary),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 2;
                          isGerant = false;
                          isServer = false;
                          isCookr = true;
                        });
                        getIt
                            .get<CookBloc>()
                            .add(LoadListCooksByResto(idResto: widget.idResto));
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: selectedIndex == 2
                              ? AppColors.primary
                              : AppColors.skyBlue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Cuisinier',
                          style: TextStyle(
                              color: selectedIndex == 2
                                  ? AppColors.white
                                  : AppColors.primary),
                        ),
                      ),
                    ),
                  ),
                ],
              )),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 8, left: 8),
        child: Column(
          children: [
            Expanded(
                child: SingleChildScrollView(
                    child: selectedIndex == 0
                        ? BlocBuilder<ManagerBloc, ManagerState>(
                            builder: (context, state) {
                            if (state is ManagerLoading) {
                              return Center(
                                child: CupertinoActivityIndicator(
                                    radius: 15, color: AppColors.secondary),
                              );
                            }
                            if (state is ManagerLoaded) {
                              print(state.managers!.length);

                              return Container(
                                child: Column(
                                  children: [
                                    for (int i = 0;
                                        i < state.managers!.length;
                                        i++)
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.of(context).push(
                                              MaterialPageRoute(
                                                  builder: ((context) =>
                                                      const StaffDetailScreen())));
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 2, vertical: 5),
                                          decoration: BoxDecoration(
                                              color: const Color(0xFFFFFFFF),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color: Color.fromARGB(
                                                        255, 244, 244, 244),
                                                    spreadRadius: 1,
                                                    offset: Offset(0, 1),
                                                    blurRadius: 1)
                                              ]),
                                          child: ListTile(
                                              dense: true,
                                              shape: RoundedRectangleBorder(
                                                side: const BorderSide(
                                                    color: Color.fromARGB(
                                                        255, 235, 235, 235)),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              leading: const CircleAvatar(
                                                  backgroundImage: AssetImage(
                                                      "assets/images/nobody_male.jpg")),
                                              title: Text(
                                                state.managers![i].firstname
                                                    .toString(),
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              subtitle: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      const Text('Statut : '),
                                                      const SizedBox(
                                                        width: 10,
                                                      ),
                                                      Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(5.0),
                                                          width: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .width *
                                                              0.2,
                                                          decoration: BoxDecoration(
                                                              color: state
                                                                          .managers![
                                                                              i]
                                                                          .status! ==
                                                                      'Libre'
                                                                  ? Colors
                                                                      .redAccent
                                                                  : Colors
                                                                      .lightGreen,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          20)),
                                                          child: Text(
                                                            textAlign: TextAlign
                                                                .center,
                                                            state.managers![i]
                                                                .status!,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white),
                                                          ))
                                                    ],
                                                  )
                                                ],
                                              ),
                                              trailing: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                      onPressed: () {},
                                                      icon: const Icon(
                                                          Icons.delete,
                                                          color: Colors.red)),
                                                  IconButton(
                                                      onPressed: () {},
                                                      icon: const Icon(
                                                          Icons.edit,
                                                          color: Colors.blue)),
                                                ],
                                              )),
                                        ),
                                      ),
                                    Container(
                                      height: 50,
                                    )
                                  ],
                                ),
                              );
                            }
                            return Container();
                          })
                        : selectedIndex == 1
                            ? BlocBuilder<ServerBloc, ServerState>(
                                builder: (context, state) {
                                if (state is ServerLoading) {
                                  return Center(
                                    child: CupertinoActivityIndicator(
                                        radius: 15, color: AppColors.secondary),
                                  );
                                }
                                if (state is ServersLoaded) {
                                  print(state.servers!.length);

                                  return Container(
                                    child: Column(
                                      children: [
                                        for (int i = 0;
                                            i < state.servers!.length;
                                            i++)
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: ((context) =>
                                                          const StaffDetailScreen())));
                                            },
                                            child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 2,
                                                      vertical: 5),
                                              decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xFFFFFFFF),
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                        color: Color.fromARGB(
                                                            255, 244, 244, 244),
                                                        spreadRadius: 1,
                                                        offset: Offset(0, 1),
                                                        blurRadius: 1)
                                                  ]),
                                              child: ListTile(
                                                  dense: true,
                                                  shape: RoundedRectangleBorder(
                                                    side: const BorderSide(
                                                        color: Color.fromARGB(
                                                            255,
                                                            235,
                                                            235,
                                                            235)),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  leading: const CircleAvatar(
                                                      backgroundImage: AssetImage(
                                                          "assets/images/nobody_male.jpg")),
                                                  title: Text(
                                                    state.servers![i].firstname
                                                        .toString(),
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                  subtitle: Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          const Text(
                                                              'Statut : '),
                                                          const SizedBox(
                                                            width: 10,
                                                          ),
                                                          Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(5.0),
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width *
                                                                  0.2,
                                                              decoration: BoxDecoration(
                                                                  color: state.servers![i].status! ==
                                                                          'Libre'
                                                                      ? Colors
                                                                          .redAccent
                                                                      : Colors
                                                                          .lightGreen,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              20)),
                                                              child: Text(
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                state
                                                                    .servers![i]
                                                                    .status!,
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .white),
                                                              ))
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  trailing: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      IconButton(
                                                          onPressed: () {},
                                                          icon: const Icon(
                                                              Icons.delete,
                                                              color:
                                                                  Colors.red)),
                                                      IconButton(
                                                          onPressed: () {},
                                                          icon: const Icon(
                                                              Icons.edit,
                                                              color:
                                                                  Colors.blue)),
                                                    ],
                                                  )),
                                            ),
                                          ),
                                        Container(
                                          height: 50,
                                        )
                                      ],
                                    ),
                                  );
                                }
                                return Container();
                              })
                            : selectedIndex == 2
                                ? BlocBuilder<CookBloc, CookState>(
                                    builder: (context, state) {
                                    if (state is CookLoading) {
                                      return Center(
                                        child: CupertinoActivityIndicator(
                                            radius: 15,
                                            color: AppColors.secondary),
                                      );
                                    }
                                    if (state is CookFailure) {
                                      return Center(
                                        child: Text(
                                            'Veuillez réessayer plus tard !!!'),
                                      );
                                    }
                                    if (state is CooksLoaded) {
                                      print(state.cooks!.length);
                                      if (state.cooks != null) {
                                        return Container(
                                          child: Column(
                                            children: [
                                              for (int i = 0;
                                                  i < state.cooks!.length;
                                                  i++)
                                                GestureDetector(
                                                  onTap: () {
                                                    Navigator.of(context).push(
                                                        MaterialPageRoute(
                                                            builder: ((context) =>
                                                                const StaffDetailScreen())));
                                                  },
                                                  child: Container(
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 2,
                                                        vertical: 5),
                                                    decoration: BoxDecoration(
                                                        color: const Color(
                                                            0xFFFFFFFF),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color: Color
                                                                  .fromARGB(
                                                                      255,
                                                                      244,
                                                                      244,
                                                                      244),
                                                              spreadRadius: 1,
                                                              offset:
                                                                  Offset(0, 1),
                                                              blurRadius: 1)
                                                        ]),
                                                    child: ListTile(
                                                        dense: true,
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          side:
                                                              const BorderSide(
                                                                  color: Color
                                                                      .fromARGB(
                                                                          255,
                                                                          235,
                                                                          235,
                                                                          235)),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        leading: const CircleAvatar(
                                                            backgroundImage:
                                                                AssetImage(
                                                                    "assets/images/nobody_male.jpg")),
                                                        title: Text(
                                                          state.cooks![i]
                                                              .firstname
                                                              .toString(),
                                                          style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                        subtitle: Column(
                                                          children: [
                                                            Row(
                                                              children: [
                                                                const Text(
                                                                    'Statut : '),
                                                                const SizedBox(
                                                                  width: 10,
                                                                ),
                                                                Container(
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            5.0),
                                                                    width: MediaQuery.of(context)
                                                                            .size
                                                                            .width *
                                                                        0.2,
                                                                    decoration: BoxDecoration(
                                                                        color: state.cooks![i].status! ==
                                                                                'Libre'
                                                                            ? Colors
                                                                                .redAccent
                                                                            : Colors
                                                                                .lightGreen,
                                                                        borderRadius:
                                                                            BorderRadius.circular(20)),
                                                                    child: Text(
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      state
                                                                          .cooks![
                                                                              i]
                                                                          .status!,
                                                                      style: TextStyle(
                                                                          color:
                                                                              Colors.white),
                                                                    ))
                                                              ],
                                                            )
                                                          ],
                                                        ),
                                                        trailing: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            IconButton(
                                                                onPressed:
                                                                    () {},
                                                                icon: const Icon(
                                                                    Icons
                                                                        .delete,
                                                                    color: Colors
                                                                        .red)),
                                                            IconButton(
                                                                onPressed:
                                                                    () {},
                                                                icon: const Icon(
                                                                    Icons.edit,
                                                                    color: Colors
                                                                        .blue)),
                                                          ],
                                                        )),
                                                  ),
                                                ),
                                              Container(
                                                height: 50,
                                              )
                                            ],
                                          ),
                                        );
                                      } else {
                                        return Center(
                                          child: Text(
                                              'Aucun cuisinier pour l\' instant'),
                                        );
                                      }
                                    }
                                    return Container();
                                  })
                                : Container(
                                    child: Text('Sélectionner un role'),
                                  )))
          ],
          //
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.router.push(AddEmployeeRoute(idResto: widget.idResto));
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }

  // void showBottomSheet(BuildContext context) {
  //   showModalBottomSheet(
  //       context: context,
  //       builder: (BuildContext context) {
  //         return Container(
  //           width: MediaQuery.of(context).size.width,
  //           child: Column(
  //             children: [
  //               Container(
  //                 alignment: Alignment.center,
  //                 margin: const EdgeInsets.only(top: 10),
  //                 padding: const EdgeInsets.all(4.0),
  //                 width: 120,
  //                 decoration: BoxDecoration(
  //                     color: Colors.blueGrey,
  //                     borderRadius: BorderRadius.circular(20)),
  //               ),
  //             ],
  //           ),
  //         );
  //       });
  // }
}
