import 'package:flutter/material.dart';

import 'package:geres/client/widgets/category_item.dart';

import '../category.dart';

class CategoryWidget extends StatefulWidget {
  const CategoryWidget({super.key});

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  final c = <FoodCategory>[
    FoodCategory(name: 'Salad', iconData: Icons.local_pizza),
    FoodCategory(name: 'pizza', iconData: Icons.restaurant),
    FoodCategory(name: 'burger', iconData: Icons.fastfood),
    FoodCategory(name: 'Milk', iconData: Icons.local_drink),
    FoodCategory(name: 'African meet', iconData: Icons.local_pizza),
    FoodCategory(name: 'juice', iconData: Icons.restaurant),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      width: MediaQuery.of(context).size.width,
      child: ListView(
          scrollDirection: Axis.horizontal,
          children: c.map((e) {
            return CategoryItem(
              f: e,
            );
          }).toList()),
    );
  }
}
