import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/offer.dart';
import '../../providers/auth_provider.dart';
import '../../theme.dart';

class OfferFormScreen extends StatefulWidget {
  final Offer? offer;

  const OfferFormScreen({super.key, this.offer});

  @override
  State<OfferFormScreen> createState() => _OfferFormScreenState();
}

class _OfferFormScreenState extends State<OfferFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _locationController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _skillsController;
  late String _type;
  late String? _domain;
  late double _duration;
  late bool _isActive;

  static const _domains = [
    'Développement mobile',
    'Web',
    'Data & IA',
    'Cybersécurité',
    'Cloud & DevOps',
    'Marketing',
    'Design UX/UI',
    'Autre',
  ];

  @override
  void initState() {
    super.initState();
    final offer = widget.offer;
    _titleController = TextEditingController(text: offer?.title ?? '');
    _locationController = TextEditingController(text: offer?.location ?? '');
    _descriptionController = TextEditingController(
      text: offer?.description ?? '',
    );
    _skillsController = TextEditingController(
      text: offer == null ? '' : offer.skills.join(', '),
    );
    _type = offer?.type ?? 'Stage';
    _domain = offer?.domain;
    _duration = (offer?.durationMonths ?? 3).toDouble();
    _isActive = offer?.isActive ?? true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final company = context.read<AuthProvider>().currentUser;
    if (company == null || !company.isEntreprise) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Connectez-vous à un compte entreprise.')),
      );
      return;
    }

    final previous = widget.offer;
    Navigator.pop(
      context,
      Offer(
        id: previous?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        company: previous?.company ?? company.nom,
        companyId: previous?.companyId ?? company.id,
        location: _locationController.text.trim(),
        type: _type,
        domain: _domain!,
        durationMonths: _duration.round(),
        description: _descriptionController.text.trim(),
        skills:
            _skillsController.text
                .split(',')
                .map((skill) => skill.trim())
                .where((skill) => skill.isNotEmpty)
                .toList(),
        candidateCount: previous?.candidateCount ?? 0,
        candidateInitials: previous?.candidateInitials ?? const [],
        isActive: _isActive,
        dateLabel: previous?.dateLabel ?? 'À l’instant',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.offer != null;

    return Scaffold(
      backgroundColor: AppColors.ivory,
      appBar: AppBar(
        title: Text(editing ? 'Modifier l’offre' : 'Publier une offre'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.section,
          ),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    editing ? 'Modifier une\noffre' : 'Publier une\noffre',
                    style: AppTextStyles.screenTitle.copyWith(height: 1.15),
                  ),
                ),
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(64),
                    bottomLeft: Radius.circular(64),
                  ),
                  child: Container(
                    width: 112,
                    height: 132,
                    color: AppColors.peach,
                    child: Image.asset(
                      'assets/images/mascotte_offre.png',
                      width: 112,
                      height: 132,
                      cacheWidth: 336,
                      cacheHeight: 396,
                      fit: BoxFit.contain,
                      errorBuilder:
                          (context, error, stackTrace) =>
                              const SizedBox.shrink(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            _fieldLabel('Intitulé du poste'),
            TextFormField(
              controller: _titleController,
              textCapitalization: TextCapitalization.sentences,
              decoration: _decoration(
                'Ex. Développeur Flutter',
                Icons.work_outline,
              ),
              validator: _required,
            ),
            const SizedBox(height: AppSpacing.lg),
            _fieldLabel('Type'),
            Row(
              children: [
                Expanded(child: _typeButton('Stage')),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: _typeButton('PFE')),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            _fieldLabel('Domaine'),
            DropdownButtonFormField<String>(
              initialValue: _domain,
              decoration: _decoration(
                'Choisir un domaine',
                Icons.category_outlined,
              ),
              items:
                  _domains
                      .map(
                        (domain) => DropdownMenuItem(
                          value: domain,
                          child: Text(domain),
                        ),
                      )
                      .toList(),
              onChanged: (value) => setState(() => _domain = value),
              validator:
                  (value) => value == null ? 'Choisissez un domaine' : null,
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                const Expanded(
                  child: Text('Durée', style: AppTextStyles.label),
                ),
                Text(
                  '${_duration.round()} mois',
                  style: AppTextStyles.label.copyWith(color: AppColors.coral),
                ),
              ],
            ),
            Slider(
              value: _duration,
              min: 1,
              max: 6,
              divisions: 5,
              activeColor: AppColors.coral,
              thumbColor: AppColors.ink,
              onChanged: (value) => setState(() => _duration = value),
            ),
            _fieldLabel('Lieu'),
            TextFormField(
              controller: _locationController,
              textCapitalization: TextCapitalization.words,
              decoration: _decoration(
                'Ex. Casablanca ou Télétravail',
                Icons.location_on_outlined,
              ),
              validator: _required,
            ),
            const SizedBox(height: AppSpacing.lg),
            _fieldLabel('Description'),
            TextFormField(
              controller: _descriptionController,
              maxLines: 5,
              maxLength: 400,
              decoration: _decoration(
                'Missions, environnement, encadrement...',
                null,
              ),
              validator: _required,
            ),
            _fieldLabel('Compétences recherchées'),
            TextFormField(
              controller: _skillsController,
              decoration: _decoration(
                'Ex. Flutter, Dart, communication',
                Icons.stars_outlined,
              ),
              validator: _required,
            ),
            if (editing)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeThumbColor: AppColors.coral,
                title: const Text('Offre active', style: AppTextStyles.label),
                value: _isActive,
                onChanged: (value) => setState(() => _isActive = value),
              ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: AppSizes.buttonHeight,
              child: FilledButton(
                onPressed: _save,
                child: Text(
                  editing ? 'Enregistrer les modifications' : 'Publier l’offre',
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
        foregroundColor: selected ? AppColors.white : AppColors.ink,
        shape: const StadiumBorder(),
        textStyle: AppTextStyles.label,
      ),
      child: Text(type),
    );
  }

  Widget _fieldLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm, top: AppSpacing.sm),
    child: Text(text, style: AppTextStyles.label),
  );

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Champ obligatoire' : null;

  InputDecoration _decoration(String hint, IconData? icon) => InputDecoration(
    hintText: hint,
    prefixIcon: icon == null ? null : Icon(icon, color: AppColors.slate),
  );
}
