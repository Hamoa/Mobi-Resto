import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:geres/routes/app_router.dart';
import 'package:geres/shared/widgets/app_button.dart';
import '../auth/data/models/proprio_model.dart';
import '../shared/locator.dart';
import '../shared/theme/app_colors.dart';
import 'restaurant/logic/restaurant_bloc.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

@RoutePage()
class TablebordScreen extends StatefulWidget {
  final ProprioModel? user;
  const TablebordScreen({super.key, required this.user});

  @override
  State<TablebordScreen> createState() => _TablebordScreenState();
}

class _TablebordScreenState extends State<TablebordScreen> {
  final List<CharData> chartData = [
    CharData("Restaurant 1", 12, 64, 70, 99),
    CharData("Restaurant 2", 20, 64, 70, 99)
  ];
  void initState() {
    // TODO: implement initState
    super.initState();

    print(widget.user!.id);
    getIt
        .get<RestaurantBloc>()
        .add(LoadRestaurantByOwner(idProprio: widget.user!.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Tableau de bord'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    alignment: Alignment.topLeft,
                    child: const Text(
                      "Statistiques globales",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    )),
                Container(
                  child: SfCartesianChart(
                    primaryXAxis: const CategoryAxis(),
                    series: [
                      StackedColumnSeries<CharData, String>(
                          dataSource: chartData,
                          xValueMapper: (CharData ch, _) => ch.x,
                          yValueMapper: (CharData ch, _) => ch.y1),
                      StackedColumnSeries<CharData, String>(
                          dataSource: chartData,
                          xValueMapper: (CharData ch, _) => ch.x,
                          yValueMapper: (CharData ch, _) => ch.y2),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    alignment: Alignment.topLeft,
                    child: const Text("Restaurants",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600))),
                BlocBuilder<RestaurantBloc, RestaurantState>(
                    builder: (context, state) {
                  if (state is RestaurantsLoaded) {
                    if (state.restos.isNotEmpty) {
                      return SizedBox(
                        height: 500,
                        child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 2,
                              crossAxisSpacing: 2,
                            ),
                            itemCount: state.restos.length,
                            itemBuilder: (context, index) {
                              String firstCharacter = state.restos[index]
                                      ['restaurantName']
                                  .toString()
                                  .substring(0, 1);
                              return Container(
                                height: 200,
                                width: 200,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [
                                    BoxShadow(
                                        color:
                                            Color.fromARGB(255, 244, 244, 244),
                                        spreadRadius: 2,
                                        offset: Offset(0, 1),
                                        blurRadius: 2)
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
                                      child: Center(
                                        child: Text(
                                          textAlign: TextAlign.center,
                                          firstCharacter,
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18),
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.primaries[index],
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Container(
                                      child: Text(
                                          'Nom : ${state.restos[index]['restaurantName']}'),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Container(
                                      child: TextButton(
                                          style: TextButton.styleFrom(
                                              fixedSize: Size(50, 20),
                                              backgroundColor:
                                                  AppColors.primary,
                                              foregroundColor: AppColors.white),
                                          onPressed: () {
                                            context.router.push(DashboardRoute(
                                                user: widget.user,
                                                resto: state.restos,
                                                index: index));
                                          },
                                          child: const Text(
                                            'Gérer',
                                            style: TextStyle(
                                                color: AppColors.white),
                                          )),
                                    )
                                  ],
                                ),
                              );
                            }),
                      );
                    } else {
                      return Container(
                        margin: EdgeInsets.only(top: 80),
                        child: AppButton(
                            bgColor: AppColors.primary,
                            width: 175,
                            child: Text(
                              'Ajouter un restaurant',
                              style: TextStyle(color: AppColors.white),
                            ),
                            onPressed: () {
                              context.router.push(AddRestaurantRoute(
                                  proprioId: widget.user!.id));
                            }),
                      );
                    }
                  }
                  return Container();
                }),
              ],
            ),
          ),
        ));
  }
}

class CharData {
  final String x;
  final int y1;
  final int y2;
  final int y3;
  final int y4;

  CharData(this.x, this.y1, this.y2, this.y3, this.y4);
}
