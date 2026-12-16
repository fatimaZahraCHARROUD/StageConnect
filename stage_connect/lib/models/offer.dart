/// Modèle minimal d'offre. À aligner avec celui de Marwa (liste des offres).
class Offer {
  final String id;
  final String title;
  final String company;
  final String location;
  final String type; // Stage PFE, Stage d'été...
  final String description;

  const Offer({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.type,
    this.description = '',
  });
}
