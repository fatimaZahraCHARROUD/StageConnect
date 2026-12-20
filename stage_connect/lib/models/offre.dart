class Offre {
  final String id;
  String titre;
  String entreprise;
  final String? entrepriseId;
  String ville;
  String domaine;
  int dureeMois;
  String type;
  List<String> competences;
  String datePublication;
  String? description;
  List<String> missions;
  String? profilRecherche;
  String? dateLimite;
  String? modeTravail;
  bool isActive;

  Offre({
    required this.id,
    required this.titre,
    required this.entreprise,
    this.entrepriseId,
    required this.ville,
    required this.domaine,
    required this.dureeMois,
    required this.type,
    required this.competences,
    required this.datePublication,
    this.description,
    this.missions = const [],
    this.profilRecherche,
    this.dateLimite,
    this.modeTravail,
    this.isActive = true,
  });

  String get dureeLabel => '$dureeMois mois';

  void update({
    String? titre,
    String? entreprise,
    String? ville,
    String? domaine,
    int? dureeMois,
    String? type,
    List<String>? competences,
    String? description,
    List<String>? missions,
    String? profilRecherche,
    String? dateLimite,
    String? modeTravail,
    bool? isActive,
  }) {
    this.titre = titre ?? this.titre;
    this.entreprise = entreprise ?? this.entreprise;
    this.ville = ville ?? this.ville;
    this.domaine = domaine ?? this.domaine;
    this.dureeMois = dureeMois ?? this.dureeMois;
    this.type = type ?? this.type;
    this.competences = competences ?? this.competences;
    this.description = description ?? this.description;
    this.missions = missions ?? this.missions;
    this.profilRecherche = profilRecherche ?? this.profilRecherche;
    this.dateLimite = dateLimite ?? this.dateLimite;
    this.modeTravail = modeTravail ?? this.modeTravail;
    this.isActive = isActive ?? this.isActive;
  }
}
