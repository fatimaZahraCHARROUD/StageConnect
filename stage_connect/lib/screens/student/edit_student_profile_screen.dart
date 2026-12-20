import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/reference_data.dart';
import '../../providers/auth_provider.dart';
import '../../theme.dart';
import '../../utils/validators.dart';
import '../../widgets/common/app_text_field.dart';
import '../../widgets/common/circle_back_button.dart';
import '../../widgets/common/primary_button.dart';

class EditStudentProfileScreen extends StatefulWidget {
  const EditStudentProfileScreen({super.key});

  @override
  State<EditStudentProfileScreen> createState() =>
      _EditStudentProfileScreenState();
}

class _EditStudentProfileScreenState extends State<EditStudentProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _schoolCtrl;
  late final TextEditingController _descriptionCtrl;
  String? _year;
  String? _domain;

  List<String> _competences = [];
  List<String> _langues = [];

  @override
  void initState() {
    super.initState();
    final student = context.read<AuthProvider>().currentUser!;
    _nameCtrl = TextEditingController(text: student.nom);
    _schoolCtrl = TextEditingController(text: student.ecole);
    _descriptionCtrl = TextEditingController(text: student.description);
    _year = ReferenceData.annees.contains(student.annee) ? student.annee : null;
    _domain =
        ReferenceData.domaines.contains(student.domaine)
            ? student.domaine
            : null;
    _competences = List.from(student.competences);
    _langues = List.from(student.langues);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _schoolCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthProvider>().updateProfile(
      nom: _nameCtrl.text.trim(),
      ecole: _schoolCtrl.text.trim(),
      annee: _year,
      domaine: _domain,
      description: _descriptionCtrl.text.trim(),
      competences: _competences,
      langues: _langues,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil mis à jour'),
        backgroundColor: AppColors.success,
      ),
    );
    Navigator.pop(context);
  }

  void _showAddDialog({required bool isSkill}) {
    final textCtrl = TextEditingController();
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: Text(
              isSkill ? 'Ajouter une compétence' : 'Ajouter une langue',
            ),
            content: TextField(
              controller: textCtrl,
              autofocus: true,
              decoration: InputDecoration(
                hintText: isSkill ? 'Ex: React Native' : 'Ex: Espagnol',
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Annuler'),
              ),
              ElevatedButton(
                onPressed: () {
                  final value = textCtrl.text.trim();
                  if (value.isEmpty) return;
                  setState(() {
                    if (isSkill) {
                      _competences.add(value);
                    } else {
                      _langues.add(value);
                    }
                  });
                  Navigator.pop(dialogContext);
                },
                child: const Text('Ajouter'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final email = context.read<AuthProvider>().currentUser?.email ?? '';

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: AppSpacing.screen,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: CircleBackButton(),
              ),
              const SizedBox(height: AppSpacing.xxl),
              const Text(
                'Modifier le profil',
                style: AppTextStyles.screenTitle,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Ces informations sont visibles par les entreprises.',
                style: AppTextStyles.body.copyWith(color: AppColors.slate),
              ),
              const SizedBox(height: AppSpacing.section),

              AppTextField(
                label: 'Nom complet',
                icon: Icons.person_outline,
                hint: 'Prénom Nom',
                controller: _nameCtrl,
                validator: Validators.required('Le nom est obligatoire'),
              ),
              const SizedBox(height: AppSpacing.xl),

              AppTextField(
                label: 'École',
                icon: Icons.account_balance_outlined,
                hint: 'ENIAD Berkane',
                controller: _schoolCtrl,
                validator: Validators.required("L'école est obligatoire"),
              ),
              const SizedBox(height: AppSpacing.xl),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppDropdownField(
                      label: 'Année',
                      value: _year,
                      items: ReferenceData.annees,
                      onChanged: (value) => setState(() => _year = value),
                      validator: (v) => v == null ? 'Choisir une année' : null,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppDropdownField(
                      label: 'Domaine',
                      value: _domain,
                      items: ReferenceData.domaines,
                      onChanged: (value) => setState(() => _domain = value),
                      validator: (v) => v == null ? 'Choisir un domaine' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),

              AppTextField(
                key: ValueKey(email),
                label: 'E-mail',
                icon: Icons.mail_outline,
                initialValue: email,
                readOnly: true,
              ),
              const SizedBox(height: AppSpacing.xl),

              AppTextField(
                label: 'Description (optionnel)',
                hint: 'Présentez-vous en quelques lignes…',
                maxLines: 4,
                controller: _descriptionCtrl,
              ),
              const SizedBox(height: AppSpacing.section),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Compétences', style: AppTextStyles.sectionTitle),
                  GestureDetector(
                    onTap: () => _showAddDialog(isSkill: true),
                    child: const Icon(Icons.add_circle, color: AppColors.coral),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              _competences.isEmpty
                  ? Text(
                    'Aucune compétence ajoutée.',
                    style: AppTextStyles.help,
                  )
                  : Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final c in _competences)
                        _editChip(c, () {
                          setState(() => _competences.remove(c));
                        }),
                    ],
                  ),
              const SizedBox(height: AppSpacing.xl),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Langues', style: AppTextStyles.sectionTitle),
                  GestureDetector(
                    onTap: () => _showAddDialog(isSkill: false),
                    child: const Icon(Icons.add_circle, color: AppColors.coral),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              _langues.isEmpty
                  ? Text('Aucune langue ajoutée.', style: AppTextStyles.help)
                  : Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final l in _langues)
                        _editChip(l, () {
                          setState(() => _langues.remove(l));
                        }),
                    ],
                  ),
              const SizedBox(height: AppSpacing.section),

              PrimaryButton(label: 'Enregistrer', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }

  Widget _editChip(String text, VoidCallback onRemove) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.pillBR,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: AppTextStyles.help.copyWith(color: AppColors.ink)),
          const SizedBox(width: AppSpacing.xs),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(Icons.close, size: 14, color: AppColors.error),
          ),
        ],
      ),
    );
  }
}
