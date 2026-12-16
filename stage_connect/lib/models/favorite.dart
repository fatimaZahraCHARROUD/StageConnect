import 'offer.dart';

class Favorite {
  final Offer offer;
  final DateTime dateAjout;

  Favorite({required this.offer, DateTime? dateAjout})
    : dateAjout = dateAjout ?? DateTime.now();
}
