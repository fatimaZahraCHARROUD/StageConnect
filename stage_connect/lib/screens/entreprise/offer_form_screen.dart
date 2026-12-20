import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/reference_data.dart';
import '../../models/offre.dart';
import '../../providers/auth_provider.dart';
import '../../providers/offre_provider.dart';
import '../../theme.dart';

class OfferFormScreen extends StatefulWidget {
  final Offre? offre;
  const OfferFormScreen({super.key, this.offre});

  @override
  State<OfferFormScreen> createState() => _OfferFormScreenState();
}

class _OfferFormScreenState extends State<OfferFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titreCtrl;
  late final TextEditingController _villeCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _competencesCtrl;
  late final TextEditingController _missionsCtrl;
  late final TextEditingController _profilCtrl;
  late final TextEditingController _dateLimiteCtrl;

  late String _type;
  late String? _domaine;
  late String? _modeTravail;
  late int _duree;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    final o = widget.offre;
    _titreCtrl = TextEditingController(text: o?.titre ?? '');
    _villeCtrl = TextEditingController(text: o?.ville ?? '');
    _descCtrl = TextEditingController(text: o?.description ?? '');
    _competencesCtrl = TextEditingController(
      text: o == null ? '' : o.competences.join(', '),
    );
    _missionsCtrl = TextEditingController(
      text: o == null ? '' : o.missions.join('\n'),
    );
    _profilCtrl = TextEditingController(text: o?.profilRecherche ?? '');
    _dateLimiteCtrl = TextEditingController(text: o?.dateLimite ?? '');
    _type = o?.type ?? 'Stage PFE';
    _domaine = o?.domaine;
    _modeTravail = o?.modeTravail;
    _duree = o?.dureeMois ?? 3;
    _isActive = o?.isActive ?? true;
  }

  @override
  void dispose() {
    _titreCtrl.dispose();
    _villeCtrl.dispose();
    _descCtrl.dispose();
    _competencesCtrl.dispose();
    _missionsCtrl.dispose();
    _profilCtrl.dispose();
    _dateLimiteCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final company = context.read<AuthProvider>().currentUser;
    if (company == null || !company.isEntreprise) return;

    final competences =
        _competencesCtrl.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList();

    final missions =
        _missionsCtrl.text
            .split('\n')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList();

    final provider = context.read<OffreProvider>();
    final previous = widget.offre;

    if (previous == null) {
      // add
      provider.addOffre(
        Offre(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          titre: _titreCtrl.text.trim(),
          entreprise: company.nom,
          entrepriseId: company.id,
          ville: _villeCtrl.text.trim(),
          domaine: _domaine!,
          dureeMois: _duree,
          type: _type,
          competences: competences,
          datePublication: 'À l\'instant',
          description: _descCtrl.text.trim(),
          missions: missions,
          profilRecherche:
              _profilCtrl.text.trim().isEmpty ? null : _profilCtrl.text.trim(),
          dateLimite:
              _dateLimiteCtrl.text.trim().isEmpty
                  ? null
                  : _dateLimiteCtrl.text.trim(),
          modeTravail: _modeTravail,
          isActive: _isActive,
        ),
      );
    } else {
      //edit
      provider.updateOffre(
        id: previous.id,
        titre: _titreCtrl.text.trim(),
        ville: _villeCtrl.text.trim(),
        domaine: _domaine,
        dureeMois: _duree,
        type: _type,
        competences: competences,
        description: _descCtrl.text.trim(),
        missions: missions,
        profilRecherche:
            _profilCtrl.text.trim().isEmpty ? null : _profilCtrl.text.trim(),
        dateLimite:
            _dateLimiteCtrl.text.trim().isEmpty
                ? null
                : _dateLimiteCtrl.text.trim(),
        modeTravail: _modeTravail,
        isActive: _isActive,
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.offre != null;
    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        backgroundColor: AppColors.ivory,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          editing ? 'Modifier l\'offre' : 'Publier une offre',
          style: AppTextStyles.sectionTitle,
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          children: [
            const Text('Intitulé du poste', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            TextFormField(
              controller: _titreCtrl,
              decoration: const InputDecoration(
                hintText: 'Ex. Développeur Flutter',
              ),
              validator:
                  (v) =>
                      v == null || v.trim().isEmpty
                          ? 'Champ obligatoire'
                          : null,
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Type', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(child: _typeButton('Stage PFE')),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: _typeButton('Stage d\'été')),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: _typeButton('Alternance')),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Domaine', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            DropdownButtonFormField<String>(
              value: _domaine,
              decoration: const InputDecoration(hintText: 'Choisir un domaine'),
              items:
                  ReferenceData.domaines
                      .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                      .toList(),
              onChanged: (v) => setState(() => _domaine = v),
              validator: (v) => v == null ? 'Choisissez un domaine' : null,
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Mode de travail', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            DropdownButtonFormField<String>(
              value: _modeTravail,
              decoration: const InputDecoration(hintText: 'Choisir un mode'),
              items: const [
                DropdownMenuItem(
                  value: 'Présentiel',
                  child: Text('Présentiel'),
                ),
                DropdownMenuItem(value: 'Hybride', child: Text('Hybride')),
                DropdownMenuItem(
                  value: 'Télétravail',
                  child: Text('Télétravail'),
                ),
              ],
              onChanged: (v) => setState(() => _modeTravail = v),
            ),
            const SizedBox(height: AppSpacing.lg),

            Row(
              children: [
                const Expanded(
                  child: Text('Durée', style: AppTextStyles.label),
                ),
                Text(
                  '$_duree mois',
                  style: AppTextStyles.label.copyWith(color: AppColors.coral),
                ),
              ],
            ),
            Slider(
              value: _duree.toDouble(),
              min: 1,
              max: 6,
              divisions: 5,
              activeColor: AppColors.coral,
              onChanged: (v) => setState(() => _duree = v.round()),
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Lieu', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            TextFormField(
              controller: _villeCtrl,
              decoration: const InputDecoration(
                hintText: 'Ex. Casablanca ou Télétravail',
              ),
              validator:
                  (v) =>
                      v == null || v.trim().isEmpty
                          ? 'Champ obligatoire'
                          : null,
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Description', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            TextFormField(
              controller: _descCtrl,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Présentation du stage...',
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Missions principales', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            TextFormField(
              controller: _missionsCtrl,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Une mission par ligne',
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Profil recherché', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            TextFormField(
              controller: _profilCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText:
                    'Ex. Étudiant en informatique, niveau intermédiaire...',
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text('Compétences recherchées', style: AppTextStyles.label),
            const SizedBox(height: AppSpacing.xs),
            TextFormField(
              controller: _competencesCtrl,
              decoration: const InputDecoration(
                hintText: 'Ex. Flutter, Dart, communication',
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            const Text(
              'Date limite de candidature',
              style: AppTextStyles.label,
            ),
            const SizedBox(height: AppSpacing.xs),
            TextFormField(
              controller: _dateLimiteCtrl,
              decoration: const InputDecoration(hintText: 'Ex. 30 juin 2027'),
            ),
            const SizedBox(height: AppSpacing.lg),

            if (editing)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeColor: AppColors.coral,
                title: const Text('Offre active', style: AppTextStyles.label),
                value: _isActive,
                onChanged: (v) => setState(() => _isActive = v),
              ),
            const SizedBox(height: AppSpacing.xl),

            SizedBox(
              height: AppSizes.buttonHeight,
              child: FilledButton(
                onPressed: _save,
                child: Text(
                  editing
                      ? 'Enregistrer les modifications'
                      : 'Publier l\'offre',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _typeButton(String type) {
    final selected = _type == type;
    return TextButton(
      onPressed: () => setState(() => _type = type),
      style: TextButton.styleFrom(
        minimumSize: const Size(0, 52),
        backgroundColor: selected ? AppColors.ink : AppColors.white,
        shape: const StadiumBorder(),
      ),
      child: Text(
        type,
        style: AppTextStyles.label.copyWith(
          color: selected ? AppColors.white : AppColors.ink,
        ),
      ),
    );
  }
}
