class ReferenceData {
  ReferenceData._();

  // ── Entreprise ──────────────────────────────────────────
  static const List<String> secteurs = [
    'Informatique',
    'Finance',
    'Marketing',
    'Télécom',
    'Industrie',
    'Conseil',
    'Santé',
    'Éducation',
    'Autre',
  ];

  // ── Étudiant ────────────────────────────────────────────
  static const List<String> annees = ['1re année', '2e année', '3e année'];

  static const List<String> domaines = [
    'Développement Mobile',
    'Développement Web',
    'Data & IA',
    'Cybersécurité',
    'Réseaux & Cloud',
    'UI/UX Design',
    'Marketing digital',
    'Finance',
    'Comptabilité',
    'Audit',
    'Communication',
    'Production',
    'Qualité',
    'Maintenance',
    'Enseignement',
    'Administration',
  ];

  // ── Offre ───────────────────────────────────────────────
  static const List<String> typesStage = [
    'Stage PFE',
    'Stage d\'été',
    'Stage d\'initiation',
    'Alternance',
  ];

  static const List<String> durees = [
    'Toutes',
    '<= 2 mois',
    '3 - 4 mois',
    '>= 5 mois',
  ];

  // ── Filtres ─────────────────────────────────────────────
  static const String tous = 'Tous';
  static const String toutes = 'Toutes';
}
