import '../../main.dart';
import 'reservation_model.dart';

class ReservationRepository {
  Future<void> addReservation(ReservationModel reservation) async {
    try {
      final response =
          await supabase.from('bookings').insert(reservation.toMap());

      if (response == null) {
        // Gérer l'erreur en conséquence
        print('Erreur lors de l\'ajout de la réservation ');
      } else {
        print('Réservation ajoutée avec succès !');
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
