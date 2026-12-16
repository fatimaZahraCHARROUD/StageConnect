import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/application.dart';
import '../../providers/application_provider.dart';
import '../../style_guide.dart';
import '../../widgets/sc_widgets.dart';

Color couleurStatut(StatutApplication s) {
  switch (s) {
    case StatutApplication.envoyee:
      return SC.info;
    case StatutApplication.entretien:
      return SC.corail;
    case StatutApplication.acceptee:
      return SC.succes;
    case StatutApplication.refusee:
      return SC.erreur;
  }
}

String _date(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

class ApplicationsTrackingScreen extends StatefulWidget {
  const ApplicationsTrackingScreen({super.key});

  @override
  State<ApplicationsTrackingScreen> createState() =>
      _ApplicationsTrackingScreenState();
}

class _ApplicationsTrackingScreenState
    extends State<ApplicationsTrackingScreen> {
  StatutApplication? _filtre; // null = Toutes

  Future<void> _confirmerRetrait(Application a) async {
    final ok = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Retirer la candidature'),
            content: Text(
              'Retirer votre candidature chez ${a.offer.company} ?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text(
                  'Annuler',
                  style: TextStyle(color: SC.ardoise),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text(
                  'Retirer',
                  style: TextStyle(
                    color: SC.erreur,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
    );
    if (ok == true && mounted) {
      context.read<ApplicationProvider>().retirer(a.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ApplicationProvider>();
    final liste = provider.parStatut(_filtre);

    return Scaffold(
      backgroundColor: SC.ivoire,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SC.margeEcran,
            SC.margeEcran,
            SC.margeEcran,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Suivi des candidatures', style: SC.sousTitre),
              const SizedBox(height: 4),
              Text(
                '${provider.total} candidature${provider.total > 1 ? 's' : ''} envoyée${provider.total > 1 ? 's' : ''}',
                style: SC.aide,
              ),
              const SizedBox(height: 20),

              // Filtres
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _chip(
                      'Toutes',
                      provider.total,
                      _filtre == null,
                      () => setState(() => _filtre = null),
                    ),
                    for (final s in StatutApplication.values)
                      _chip(
                        libelleStatutApplication(s),
                        provider.nombreParStatut(s),
                        _filtre == s,
                        () => setState(() => _filtre = s),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              Expanded(
                child:
                    liste.isEmpty
                        ? SCEmptyState(
                          icon: Icons.description_outlined,
                          titre: 'Aucune candidature',
                          message:
                              _filtre == null
                                  ? 'Postulez à une offre pour suivre son avancement ici.'
                                  : 'Aucune candidature « ${libelleStatutApplication(_filtre!)} » pour le moment.',
                        )
                        : ListView.builder(
                          itemCount: liste.length,
                          itemBuilder: (_, i) => _carte(liste[i]),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, int n, bool actif, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: actif ? SC.encre : SC.blanc,
          borderRadius: BorderRadius.circular(SC.rPilule),
        ),
        child: Text(
          '$label $n',
          style: TextStyle(
            color: actif ? SC.blanc : SC.encre,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _carte(Application a) {
    final couleur = couleurStatut(a.statut);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SC.blanc,
        borderRadius: BorderRadius.circular(SC.rCarte),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: SC.pechePale,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.business, color: SC.corail),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      a.offer.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: SC.encre,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${a.offer.company} • ${a.offer.location}',
                      style: SC.aide,
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: SC.ardoise),
                onSelected: (_) => _confirmerRetrait(a),
                itemBuilder:
                    (_) => const [
                      PopupMenuItem(
                        value: 'retirer',
                        child: Text('Retirer la candidature'),
                      ),
                    ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              SCBadge(text: libelleStatutApplication(a.statut), color: couleur),
              const Spacer(),
              Text('Envoyée le ${_date(a.dateEnvoi)}', style: SC.aide),
            ],
          ),
        ],
      ),
    );
  }
}
