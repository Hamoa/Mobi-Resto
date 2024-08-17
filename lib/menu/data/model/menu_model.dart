import 'package:uuid/uuid.dart';

class MenuModel {
  final String? id;
  final String? name_plat;
  final String? description;
  final String? ingredients;
  final double? price;
  final String? image;
  final bool is_available;
  final String? id_resto;
  final int duration;
  final double rate;
  final List<String?>? favories;

  MenuModel(
      {required this.id,
      required this.name_plat,
      required this.description,
      required this.ingredients,
      required this.price,
      required this.image,
      required this.is_available,
      required this.id_resto,
      required this.duration,
      required this.rate,
      required this.favories});

  factory MenuModel.fromJson(Map<String, dynamic> json) {
    return MenuModel(
      id: json['id'] ?? const Uuid().v4(),
      name_plat: json['name_plat'],
      description: json['description'],
      ingredients: json['ingredients'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      is_available: json['is_available'] == true,
      id_resto: json['id_resto'],
      duration: (json['duration'] as num).toInt(),
      rate: (json['rate'] as num).toDouble(),
      favories: json["favories"] == null
          ? []
          : json["favories"].map<String>((i) => i as String).toList(),
    );
  }

  Map<String?, dynamic>? toMap() {
    return {
      'id': id ?? const Uuid().v4(),
      'name_plat': name_plat,
      'description': description,
      'ingredients': ingredients ?? '',
      'price': price,
      'image': image,
      'is_available': is_available,
      'id_resto': id_resto ?? '',
      'duration': duration,
      'rate': rate,
      'favories': favories ?? [],
    };
  }
}
