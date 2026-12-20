import 'offre.dart';

class Favorite {
  final Offre offre;
  final DateTime dateAjout;

  Favorite({required this.offre, DateTime? dateAjout})
      : dateAjout = dateAjout ?? DateTime.now();
}