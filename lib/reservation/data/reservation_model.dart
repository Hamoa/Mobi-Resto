import 'package:uuid/uuid.dart';

class ReservationModel {
  final String id;
  final String nomRestaurant;
  final String date;
  final String heure;
  final int nbrePersonnes;
  final String references;
  final String status;
  final String idClient;

  ReservationModel(
      {required this.id,
      required this.nomRestaurant,
      required this.date,
      required this.heure,
      required this.nbrePersonnes,
      required this.references,
      required this.status,
      required this.idClient});

  factory ReservationModel.fromJson(Map<String, dynamic> json) {
    return ReservationModel(
      id: json['id'],
      nomRestaurant: json['name_restaurant'],
      date: json['date'],
      heure: json['heure'],
      nbrePersonnes: (json['nombre_personnes'] as num).toInt(),
      references: json['references'],
      status: json['status'],
      idClient: json['id_client'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name_restaurant': nomRestaurant,
      'date': date,
      'heure': heure,
      'nombre_personnes': nbrePersonnes,
      'references': references,
      'status': status,
      'id_client': idClient,
    };
  }
}
