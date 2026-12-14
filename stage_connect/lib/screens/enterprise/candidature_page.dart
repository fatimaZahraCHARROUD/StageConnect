import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/widgets/candidature/libelle_statut.dart';
import '../../models/candidature.dart';
import '../../providers/candidature_provider.dart';
import '../../widgets/search _bar.dart';
import '../../widgets/candidature_header.dart';
import '../../widgets/candidature/etat_vide.dart';
import '../../widgets/candidature/filter_status.dart';
import '../../widgets/candidature/carte_candidate.dart';



// La page qui affiche la liste des candidats pour un poste
class CandidatsPage extends StatefulWidget {
  final String poste;

  const CandidatsPage({super.key, required this.poste});

  @override
  State<CandidatsPage> createState() => _CandidatsPageState();
}

class _CandidatsPageState extends State<CandidatsPage> {
  StatutCandidature? _statutChoisi; // null veut dire "Tous"
  String _recherche = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CandidatureProvider>();

    // 1. On filtre par statut
    List<Candidature> liste;
    if (_statutChoisi == null) {
      liste = provider.candidatures;
    } else {
      liste = provider.parStatut(_statutChoisi!);
    }

    // 2. On filtre par texte recherché (nom ou poste)
    final texte = _recherche.toLowerCase();
    liste = liste.where((c) {
      return c.nomCandidat.toLowerCase().contains(texte) ||
          c.poste.toLowerCase().contains(texte);
    }).toList();

    // Message de l'état vide
    String message = 'Aucun candidat pour le moment.';
    if (_statutChoisi != null) {
      message =
          'Aucun candidat « ${libelleStatut(_statutChoisi!)} » pour le moment.';
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              EnTete(titre: 'Candidats', sousTitre: widget.poste),
              const SizedBox(height: 24),
              BarreRecherche(
                onChanged: (valeur) {
                  setState(() {
                    _recherche = valeur;
                  });
                },
              ),
              const SizedBox(height: 16),
              FiltreStatuts(
                statutChoisi: _statutChoisi,
                onSelection: (statut) {
                  setState(() {
                    _statutChoisi = statut;
                  });
                },
              ),
              const SizedBox(height: 16),
              Expanded(
                child: liste.isEmpty
                    ? EtatVide(message: message)
                    : ListView.builder(
                        itemCount: liste.length,
                        itemBuilder: (context, index) {
                          return CarteCandidat(candidature: liste[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
