class ManagerModel {
  final String id;
  final String firstname;
  final String lastname;
  final String date_embauche;
  final double salaire;
  final int experience;
  final String idUser;
  final String idResto;
  final String status;

  ManagerModel(
      {required this.id,
      required this.firstname,
      required this.lastname,
      required this.date_embauche,
      required this.salaire,
      required this.experience,
      required this.idUser,
      required this.idResto,
      required this.status});

  Map<String, dynamic> toMap() {
    return {
      "id": id.toString(),
      "firstname": firstname,
      "lastname": lastname,
      "date_embauche": date_embauche,
      "salaire": salaire,
      "experience": experience,
      "id_user": idUser,
      "id_resto": idResto,
      "status": status,
    };
  }

  factory ManagerModel.fromJson(Map<String, dynamic> json) {
    return ManagerModel(
      id: json['id'].toString(), // Parse String to Uuid
      firstname: json['firstname'],
      lastname: json['lastname'],
      date_embauche: json['date_embauche'],
      salaire: (json['salaire'] as num).toDouble(),
      experience: (json['experience'] as num).toInt(),
      idUser: json['id_user'],
      idResto: json['id_resto'],
      status: json['status'] ?? 'Libre',
    );
  }

  ManagerModel copyWith({
    String? id,
    String? firstname,
    String? lastname,
    String? date_embauche,
    double? salaire,
    int? experience,
    String? idUser,
    String? idResto,
  }) {
    return ManagerModel(
        id: id ?? this.id,
        firstname: firstname ?? this.firstname,
        lastname: lastname ?? this.lastname,
        date_embauche: date_embauche ?? this.date_embauche,
        salaire: salaire ?? this.salaire,
        experience: experience ?? this.experience,
        idUser: idUser ?? this.idUser,
        idResto: idResto ?? this.idResto,
        status: status ?? 'Libre');
  }
}
