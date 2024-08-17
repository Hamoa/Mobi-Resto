class ServerModel {
  final String id;
  final String firstname;
  final String lastname;
  final String date_embauche;
  final double salaire;
  final String references_professionnels;
  final bool formation;
  final String idUser;
  final String idResto;
  final String? status;

  ServerModel(
      {required this.id,
      required this.firstname,
      required this.lastname,
      required this.date_embauche,
      required this.salaire,
      required this.references_professionnels,
      required this.formation,
      required this.idUser,
      required this.idResto,
      required this.status});

  ServerModel copyWith(
      {String? id,
      String? firstname,
      String? lastname,
      String? date_embauche,
      double? salaire,
      String? references_professionnels,
      bool? formation,
      String? idUser,
      String? idResto,
      String? status}) {
    return ServerModel(
      id: id ?? this.id,
      firstname: firstname ?? this.firstname,
      lastname: lastname ?? this.lastname,
      date_embauche: date_embauche ?? this.date_embauche,
      salaire: salaire ?? this.salaire,
      references_professionnels:
          references_professionnels ?? this.references_professionnels,
      formation: formation ?? this.formation,
      idUser: idUser ?? this.idUser,
      idResto: idResto ?? this.idResto,
      status: status ?? 'Libre',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id.toString(),
      "firstname": firstname,
      "lastname": lastname,
      "date_embauche": date_embauche,
      "salaire": salaire,
      "references_professionnels": references_professionnels,
      "formation": formation,
      "id_user": idUser,
      "id_resto": idResto,
      "status": status,
    };
  }

  factory ServerModel.fromJson(Map<String, dynamic> json) {
    return ServerModel(
      id: json['id'].toString(),
      firstname: json['firstname'],
      lastname: json['lastname'],
      date_embauche: json['date_embauche'],
      salaire: (json['salaire'] as num).toDouble(),
      references_professionnels: json['references_professionnels'],
      formation: json['formation'],
      idUser: json['id_user'],
      idResto: json['id_resto'],
      status: json['status'] ?? 'Libre',
    );
  }
}
