class ClientModel {
  final String id;
  final String firstname;
  final String lastname;
  final String phone;
  final String idUser;

  ClientModel({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.phone,
    required this.idUser,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id.toString(),
      "firstname": firstname,
      "lastname": lastname,
      "phone": phone,
      "id_user": idUser,
    };
  }

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'].toString(), // Parse String to Uuid
      firstname: json['firstname'],
      lastname: json['lastname'],
      phone: json['phone'],
      idUser: json['id_user'],
    );
  }
}
