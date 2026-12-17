import 'package:flutter/material.dart';

/// Tokens du Style Guide StageConnect (palette, rayons, typographie).
/// Police : Inter (ajoutez-la dans pubspec.yaml si vous voulez l'appliquer
/// globalement : ThemeData(fontFamily: 'Inter')).
class SC {
  // Couleurs
  static const Color corail = Color(0xFFF0714F);
  static const Color encre = Color(0xFF121216);
  static const Color ardoise = Color(0xFF94A3B8);
  static const Color pechePale = Color(0xFFFCE6DC);
  static const Color ivoire = Color(0xFFFAF7F2);
  static const Color blanc = Color(0xFFFFFFFF);
  static const Color succes = Color(0xFF34A853);
  static const Color info = Color(0xFF4285F4);
  static const Color erreur = Color(
    0xFFE5484D,
  ); // statut "Refusée" (hors guide)

  // Rayons
  static const double rChamp = 20;
  static const double rCarte = 24;
  static const double rNav = 32;
  static const double rPilule = 9999;

  // Espacements
  static const double margeEcran = 24;
  static const double sectionGap = 32;

  // Typographie
  static const TextStyle titreEcran = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w700,
    color: encre,
  );
  static const TextStyle sousTitre = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: encre,
  );
  static const TextStyle titreSection = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: encre,
  );
  static const TextStyle texte = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: encre,
  );
  static const TextStyle libelle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: encre,
  );
  static const TextStyle aide = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: ardoise,
  );
}
