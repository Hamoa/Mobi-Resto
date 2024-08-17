import 'package:flutter/material.dart';
import 'package:geres/client/category.dart';

class CategoryItem extends StatefulWidget {
  FoodCategory f;
  CategoryItem({super.key, required this.f});

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  bool categoryState = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          categoryState = !categoryState;
        });
      },
      child: Container(
        height: 120,
        width: MediaQuery.of(context).size.width / 4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CircleAvatar(
              radius: MediaQuery.of(context).size.width / 12,
              backgroundColor: categoryState ? Colors.deepOrange : null,
              child: Icon(widget.f.iconData),
            ),
            Text(widget.f.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                ))
          ],
        ),
      ),
    );
  }
}
