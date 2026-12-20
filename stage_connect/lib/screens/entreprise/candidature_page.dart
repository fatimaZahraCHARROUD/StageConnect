import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/providers/auth_provider.dart';
import 'package:stage_connect/providers/offre_provider.dart';
import '../../models/candidature.dart';
import '../../providers/candidature_provider.dart';
import '../../theme.dart';
import '../../widgets/common/search _bar.dart';
import '../../widgets/entreprise/candidature/etat_vide.dart';
import '../../widgets/entreprise/candidature/filter_status.dart';
import '../../widgets/entreprise/candidature/carte_candidate.dart';
import '../../data/data.dart';

class CandidatsPage extends StatefulWidget {
  const CandidatsPage({super.key});

  @override
  State<CandidatsPage> createState() => _CandidatsPageState();
}

class _CandidatsPageState extends State<CandidatsPage> {
  StatutCandidature? _statutChoisi;
  String _recherche = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CandidatureProvider>();
    final company = context.watch<AuthProvider>().currentUser;
    final offerProvider = context.watch<OffreProvider>();

    // Offres de l'entreprise connectée
    final offresEntreprise =
        offerProvider
            .offresParEntreprise(company?.id ?? '')
            .where((o) => o.isActive)
            .toList();
    final offreIds = offresEntreprise.map((o) => o.id).toSet();
    // Candidatures de cette entreprise seulement (avant filtre statut)
    final candidaturesEntreprise =
        provider.candidatures
            .where((c) => offreIds.contains(c.offreId))
            .toList();

    // Filtre statut
    List<Candidature> liste = candidaturesEntreprise;
    if (_statutChoisi != null) {
      liste = liste.where((c) => c.statut == _statutChoisi).toList();
    }

    // Filtre texte avec le nom actuel de l'étudiant
    final texte = _recherche.toLowerCase();

    liste =
        liste.where((c) {
          final etudiant = seedUsers.firstWhere((u) => u.id == c.etudiantId);

          final nomEtudiant = etudiant.nom.toLowerCase();

          return nomEtudiant.contains(texte) ||
              c.poste.toLowerCase().contains(texte);
        }).toList();

    String message = 'Aucun candidat pour le moment.';
    if (_statutChoisi != null) {
      message =
          'Aucun candidat « ${libelleStatut(_statutChoisi!)} » pour le moment.';
    }

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        title: const Text('Candidats', style: AppTextStyles.dashboardTitle),
      ),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xxl,
            AppSpacing.xxl,
            AppSpacing.xxl,
            AppSpacing.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BarreRecherche(
                onChanged: (valeur) {
                  setState(() {
                    _recherche = valeur;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              FiltreStatuts(
                statutChoisi: _statutChoisi,
                onSelection: (statut) => setState(() => _statutChoisi = statut),
                candidatures: candidaturesEntreprise,
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child:
                    liste.isEmpty
                        ? EtatVide(message: message)
                        : ListView.builder(
                          padding: const EdgeInsets.only(
                            bottom: AppSizes.navHeight + AppSpacing.section * 2,
                          ),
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
