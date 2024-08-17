import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import '../shared/theme/app_colors.dart';

@RoutePage()
class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  List<String> stockItems = [
    'Viande',
    'Poisson',
    'Légumes',
    'Fruits',
    'Vins',
  ];

  String selectedStockItem = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Stock'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(30),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                direction: Axis.horizontal,
                spacing: 8.0,
                children: stockItems.map((item) {
                  return FilterChip(
                    selectedColor: Colors.blue,
                    label: Text(item),
                    selected: selectedStockItem == item,
                    onSelected: (bool selected) {
                      setState(() {
                        selectedStockItem = selected ? item : '';
                      });
                    },
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GridView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 5,
                  childAspectRatio: 0.7, // Adjust the aspect ratio as needed
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.variantGray),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                      color: Color.fromARGB(255, 244, 244, 244),
                                      spreadRadius: 1,
                                      offset: Offset(0, 1),
                                      blurRadius: 1)
                                ],
                                border:
                                    Border.all(color: AppColors.variantGray),
                                image: const DecorationImage(
                                  image: AssetImage("assets/images/vin.png"),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Nom du produit: Vin'),
                                const SizedBox(
                                  height: 1,
                                ),
                                const Text('Quantité: 10'),
                                const SizedBox(
                                  height: 1,
                                ),
                                const Text('En rupture de stock'),
                                const SizedBox(
                                  height: 1,
                                ),
                                Center(
                                  child: TextButton(
                                    style: ButtonStyle(
                                        maximumSize:
                                            WidgetStateProperty.all<Size>(
                                                const Size(100, 50)),
                                        minimumSize:
                                            WidgetStateProperty.all<Size>(
                                                const Size(50, 25)),
                                        backgroundColor:
                                            WidgetStateProperty.all<Color?>(
                                                AppColors.secondary)),
                                    onPressed: () {},
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.mode_edit,
                                          size: 14,
                                          color: AppColors.white,
                                        ),
                                        SizedBox(
                                          width: 3,
                                        ),
                                        Text(
                                          'Modifier',
                                          style:
                                              TextStyle(color: AppColors.white),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(
                height: 50,
              )
            ],
          ),
        ),
        floatingActionButton: SizedBox(
          width: 125,
          child: FloatingActionButton(
              isExtended: true,
              onPressed: () {
                showBottomSheet(context);
              },
              child: const Row(
                children: [
                  Icon(
                    Icons.add,
                    color: AppColors.white,
                    size: 18,
                  ),
                  SizedBox(
                    width: 2,
                  ),
                  Text(
                    'Ajouter article',
                    style: TextStyle(color: AppColors.white),
                  )
                ],
              )),
        ));
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(2.0),
                  width: 120,
                  decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(20)),
                ),
              ],
            ),
          );
        });
  }
}
