import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import 'data/reservation_model.dart';

@RoutePage()
class ListReservationsScreen extends StatefulWidget {
  final idClient;
  ListReservationsScreen({super.key, required this.idClient});

  @override
  State<ListReservationsScreen> createState() => _ListReservationsScreenState();
}

class _ListReservationsScreenState extends State<ListReservationsScreen> {
  final List<ReservationModel> _reservations = [
    ReservationModel(
      id: const Uuid().v4(),
      nomRestaurant: 'Restaurant A',
      date: '15/06/2023',
      heure: '19:30',
      nbrePersonnes: 4,
      references: 'Ref. 001',
      status: 'Confirmée',
      idClient: '',
    ),
    ReservationModel(
      id: const Uuid().v4(),
      nomRestaurant: 'Restaurant B',
      date: '16/06/2023',
      heure: '18:00',
      nbrePersonnes: 2,
      references: 'Ref. 002',
      status: 'En attente',
      idClient: '',
    ),
    ReservationModel(
      id: const Uuid().v4(),
      nomRestaurant: 'Restaurant C',
      date: '17/06/2023',
      heure: '20:15',
      nbrePersonnes: 6,
      references: 'Ref. 003',
      status: 'Annulée',
      idClient: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des réservations'),
      ),
      body: ListView.builder(
        itemCount: _reservations.length,
        itemBuilder: (context, index) {
          final reservation = _reservations[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 5),
            child: ListTile(
              dense: true,
              shape: RoundedRectangleBorder(
                side:
                    const BorderSide(color: Color.fromARGB(255, 235, 235, 235)),
                borderRadius: BorderRadius.circular(10),
              ),
              title: Text(reservation.nomRestaurant),
              subtitle: Text(
                  '${reservation.date} - ${reservation.heure} | ${reservation.nbrePersonnes} personnes'),
              trailing: Text(reservation.status),
            ),
          );
        },
      ),
    );
  }
}
