import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/candidature.dart';
import '../../providers/candidature_provider.dart';
import '../../theme.dart';
import '../../widgets/candidature_header.dart';
import '../../widgets/candidature/etat_vide.dart';
import '../../widgets/candidature/libelle_statut.dart';

// Page de détail d'une candidature (même style que la liste des candidats)
class CandidatureDetailPage extends StatelessWidget {
  final String candidatureId;

  const CandidatureDetailPage({super.key, required this.candidatureId});

  @override
  Widget build(BuildContext context) {
    // On relit la candidature depuis le provider pour suivre les changements
    final provider = context.watch<CandidatureProvider>();
    final Candidature? candidature =
        provider.candidatures.where((c) => c.id == candidatureId).firstOrNull;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              EnTete(titre: 'Candidature', sousTitre: candidature?.poste ?? ''),
              const SizedBox(height: 24),
              Expanded(
                child:
                    candidature == null
                        ? const EtatVide(message: 'Candidature introuvable.')
                        : _Contenu(candidature: candidature),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Contenu extends StatelessWidget {
  final Candidature candidature;

  const _Contenu({required this.candidature});

  String _formaterDate(DateTime date) {
    final jour = date.day.toString().padLeft(2, '0');
    final mois = date.month.toString().padLeft(2, '0');
    return '$jour/$mois/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final String initiale =
        candidature.nomCandidat.isNotEmpty
            ? candidature.nomCandidat[0].toUpperCase()
            : '?';

    return ListView(
      children: [
        // Carte du candidat (même style que CarteCandidat)
        _Bloc(
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.orangeClair,
                child: Text(
                  initiale,
                  style: const TextStyle(
                    fontSize: 20,
                    color: AppColors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      candidature.nomCandidat,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.texte,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      candidature.poste,
                      style: const TextStyle(color: AppColors.texteGris),
                    ),
                  ],
                ),
              ),
              _Badge(texte: libelleStatut(candidature.statut)),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Informations
        const _Titre('Informations'),
        const SizedBox(height: 12),
        _Bloc(
          child: Column(
            children: [
              _LigneInfo(
                icone: Icons.work_outline,
                libelle: 'Poste',
                valeur: candidature.poste,
              ),
              const Divider(height: 24, color: AppColors.bordure),
              _LigneInfo(
                icone: Icons.calendar_today_outlined,
                libelle: 'Reçue le',
                valeur: _formaterDate(candidature.dateReception),
              ),
              const Divider(height: 24, color: AppColors.bordure),
              _LigneInfo(
                icone: Icons.flag_outlined,
                libelle: 'Statut',
                valeur: libelleStatut(candidature.statut),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Changement de statut (puces comme les filtres de la liste)
        const _Titre('Changer le statut'),
        const SizedBox(height: 12),
        Wrap(
          runSpacing: 10,
          children:
              StatutCandidature.values.map((statut) {
                return _PuceStatut(
                  libelle: libelleStatut(statut),
                  actif: candidature.statut == statut,
                  onTap: () {
                    context.read<CandidatureProvider>().changerStatut(
                      candidature.id,
                      statut,
                    );
                  },
                );
              }).toList(),
        ),
        const SizedBox(height: 32),

        // Suppression
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.delete_outline),
            label: const Text(
              'Supprimer la candidature',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              backgroundColor: AppColors.blanc,
              side: const BorderSide(color: AppColors.bordure),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () => _confirmerSuppression(context),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Future<void> _confirmerSuppression(BuildContext context) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: AppColors.blanc,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Text('Supprimer ?'),
            content: const Text(
              'Cette candidature sera définitivement supprimée.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text(
                  'Annuler',
                  style: TextStyle(color: AppColors.texteGris),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text(
                  'Supprimer',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );
    if (confirme == true && context.mounted) {
      context.read<CandidatureProvider>().supprimerCandidature(candidature.id);
      Navigator.pop(context);
    }
  }
}

// Bloc blanc arrondi avec bordure (comme CarteCandidat)
class _Bloc extends StatelessWidget {
  final Widget child;

  const _Bloc({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blanc,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.bordure),
      ),
      child: child,
    );
  }
}

class _Titre extends StatelessWidget {
  final String texte;

  const _Titre(this.texte);

  @override
  Widget build(BuildContext context) {
    return Text(
      texte,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.texte,
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String texte;

  const _Badge({required this.texte});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.orangeClair,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texte,
        style: const TextStyle(
          color: AppColors.orange,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LigneInfo extends StatelessWidget {
  final IconData icone;
  final String libelle;
  final String valeur;

  const _LigneInfo({
    required this.icone,
    required this.libelle,
    required this.valeur,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: AppColors.orangeClair,
            shape: BoxShape.circle,
          ),
          child: Icon(icone, color: AppColors.orange, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            libelle,
            style: const TextStyle(color: AppColors.texteGris),
          ),
        ),
        Text(
          valeur,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.texte,
          ),
        ),
      ],
    );
  }
}

// Puce de statut, même style que PuceFiltre (sans compteur)
class _PuceStatut extends StatelessWidget {
  final String libelle;
  final bool actif;
  final VoidCallback onTap;

  const _PuceStatut({
    required this.libelle,
    required this.actif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: actif ? AppColors.orange : AppColors.blanc,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: actif ? AppColors.orange : AppColors.bordure,
          ),
        ),
        child: Text(
          libelle,
          style: TextStyle(
            color: actif ? AppColors.blanc : AppColors.texte,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
