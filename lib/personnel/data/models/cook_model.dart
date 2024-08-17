class CookModel {
  final String id;
  final String firstname;
  final String lastname;
  final String date_embauche;
  final double salaire;
  final String experience;
  final String specialite_culinaire;
  final String idUser;
  final String idResto;
  final String status;

  CookModel(
      {required this.id,
      required this.firstname,
      required this.lastname,
      required this.date_embauche,
      required this.salaire,
      required this.experience,
      required this.specialite_culinaire,
      required this.idUser,
      required this.idResto,
      required this.status});

  CookModel copyWith({
    String? id,
    String? firstname,
    String? lastname,
    String? date_embauche,
    double? salaire,
    String? experience,
    String? specialite_culinaire,
    String? idUser,
    String? idResto,
  }) {
    return CookModel(
        id: id ?? this.id,
        firstname: firstname ?? this.firstname,
        lastname: lastname ?? this.lastname,
        date_embauche: date_embauche ?? this.date_embauche,
        salaire: salaire ?? this.salaire,
        experience: experience ?? this.experience,
        specialite_culinaire: specialite_culinaire ?? this.specialite_culinaire,
        idUser: idUser ?? this.idUser,
        idResto: idResto ?? this.idResto,
        status: status ?? 'Libre');
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id.toString(),
      "firstname": firstname,
      "lastname": lastname,
      "date_embauche": date_embauche,
      "salaire": salaire,
      "experience": experience,
      "specialite_culinaire": specialite_culinaire,
      "id_user": idUser,
      "id_resto": idResto,
      "status": status,
    };
  }

  factory CookModel.fromJson(Map<String, dynamic> json) {
    return CookModel(
      id: json['id'].toString(),
      firstname: json['firstname'],
      lastname: json['lastname'],
      date_embauche: json['date_embauche'],
      salaire: (json['salaire'] as num).toDouble(),
      experience: json['experience'],
      specialite_culinaire: json['specialite_culinaire'],
      idUser: json['id_user'],
      idResto: json['id_resto'],
      status: json['status'] ?? 'Libre',
    );
  }
}
