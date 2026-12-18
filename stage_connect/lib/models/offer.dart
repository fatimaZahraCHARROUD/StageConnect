/// Modèle minimal d'offre (utilisé par l'espace entreprise / ancien code).
class Offer {
  final String id;
  final String title;
  final String company;
  final String companyId;
  final String location;
  final String type;
  final String domain;
  final int durationMonths;
  final String description;
  final List<String> skills;
  final int candidateCount;
  final List<String> candidateInitials;
  final bool isActive;
  final String dateLabel;

  const Offer({
    required this.id,
    required this.title,
    required this.company,
    this.companyId = '',
    required this.location,
    required this.type,
    this.domain = 'Autre',
    this.durationMonths = 3,
    this.description = '',
    this.skills = const [],
    this.candidateCount = 0,
    this.candidateInitials = const [],
    this.isActive = true,
    this.dateLabel = 'À l’instant',
  });
}

/// Modèle complet d'offre (utilisé par l'espace étudiant / OffreProvider).
class Offre {
  final String id;
  final String titre;
  final String entreprise;
  final String ville;
  final String domaine;
  final int dureeMois;
  final String type;
  final String description;
  final List<String> competences;
  final String datePublication;

  const Offre({
    required this.id,
    required this.titre,
    required this.entreprise,
    required this.ville,
    required this.domaine,
    required this.dureeMois,
    required this.type,
    required this.description,
    required this.competences,
    required this.datePublication,
  });

  String get initiales {
    final parts = entreprise.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return entreprise.isNotEmpty ? entreprise[0].toUpperCase() : '?';
  }

  String get dureeLabel => '$dureeMois mois';

  factory Offre.fromMap(Map<String, dynamic> map) {
    return Offre(
      id: map['id'] as String,
      titre: map['titre'] as String,
      entreprise: map['entreprise'] as String,
      ville: map['ville'] as String,
      domaine: map['domaine'] as String,
      dureeMois: (map['dureeMois'] as num).toInt(),
      type: map['type'] as String,
      description: map['description'] as String,
      competences: List<String>.from(map['competences'] as List),
      datePublication: map['datePublication'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titre': titre,
      'entreprise': entreprise,
      'ville': ville,
      'domaine': domaine,
      'dureeMois': dureeMois,
      'type': type,
      'description': description,
      'competences': competences,
      'datePublication': datePublication,
    };
  }
}
