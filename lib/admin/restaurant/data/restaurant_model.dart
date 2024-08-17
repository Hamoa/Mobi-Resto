class RestaurantModel {
  final String id;
  final String restaurantName;
  final String address;
  final String openingHour;
  final String closingHour;
  final double lat;
  final double long;
  final String phone;
  final String email;
  final String siteWeb;
  final List<String> photos;
  final String description;
  final String idProprio;

  RestaurantModel(
      {required this.id,
      required this.restaurantName,
      required this.address,
      required this.openingHour,
      required this.closingHour,
      required this.lat,
      required this.long,
      required this.phone,
      required this.email,
      required this.siteWeb,
      required this.photos,
      required this.description,
      required this.idProprio});

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['id'].toString(),
      restaurantName: json['restaurant_name'],
      address: json['address'],
      openingHour: json['opening_hour'],
      closingHour: json['closing_hour'],
      lat: (json['lat'] as num).toDouble(),
      long: (json['long'] as num).toDouble(),
      phone: json['phone'],
      email: json['email'],
      siteWeb: json['site_web'],
      photos: List<String>.from(json['photos']),
      description: json['description'],
      idProprio: json['id_proprio'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id.toString(),
      'restaurant_name': restaurantName,
      'address': address,
      'opening_hour': openingHour,
      'closing_hour': closingHour,
      'lat': lat,
      'long': long,
      'phone': phone,
      'email': email,
      'site_web': siteWeb,
      'photos': photos,
      'description': description,
      'id_proprio': idProprio
    };
  }
}
