import '../models/offer.dart';

/// Offres de test (à remplacer par OfferProvider quand il sera prêt).
const List<Offer> dummyOffers = [
  Offer(
    id: 'o1',
    title: 'Développeur Mobile Flutter',
    company: 'TechCorp',
    location: 'Casablanca',
    type: 'Stage PFE',
    description: 'Développement de l\'application mobile de l\'entreprise.',
  ),
  Offer(
    id: 'o2',
    title: 'Data Analyst Junior',
    company: 'DataMind',
    location: 'Rabat',
    type: 'Stage d\'été',
    description: 'Analyse et visualisation de données.',
  ),
  Offer(
    id: 'o3',
    title: 'UI/UX Designer',
    company: 'Pixelab',
    location: 'Oujda',
    type: 'Stage PFE',
    description: 'Conception d\'interfaces mobiles.',
  ),
];
