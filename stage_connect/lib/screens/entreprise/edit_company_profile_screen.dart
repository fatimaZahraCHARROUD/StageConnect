import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/reference_data.dart';
import '../../providers/auth_provider.dart';
import '../../theme.dart';
import '../../utils/validators.dart';
import '../../widgets/common/app_text_field.dart';
import '../../widgets/common/circle_back_button.dart';
import '../../widgets/common/primary_button.dart';

class EditCompanyProfileScreen extends StatefulWidget {
  const EditCompanyProfileScreen({super.key});

  @override
  State<EditCompanyProfileScreen> createState() =>
      _EditCompanyProfileScreenState();
}

class _EditCompanyProfileScreenState extends State<EditCompanyProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _recruiterCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _websiteCtrl;
  late final TextEditingController _descriptionCtrl;
  String? _sector;

  @override
  void initState() {
    super.initState();
    final company = context.read<AuthProvider>().currentUser!;
    _nameCtrl = TextEditingController(text: company.nom);
    _cityCtrl = TextEditingController(text: company.ville);
    _recruiterCtrl = TextEditingController(text: company.nomRecruteur);
    _phoneCtrl = TextEditingController(text: company.telephone);
    _addressCtrl = TextEditingController(text: company.adresse);
    _websiteCtrl = TextEditingController(text: company.siteWeb);
    _descriptionCtrl = TextEditingController(text: company.description);
    _sector =
        ReferenceData.secteurs.contains(company.secteur)
            ? company.secteur
            : null;
  }

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _cityCtrl,
      _recruiterCtrl,
      _phoneCtrl,
      _addressCtrl,
      _websiteCtrl,
      _descriptionCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthProvider>().updateProfile(
      nom: _nameCtrl.text.trim(),
      secteur: _sector,
      ville: _cityCtrl.text.trim(),
      nomRecruteur: _recruiterCtrl.text.trim(),
      telephone: _phoneCtrl.text.trim(),
      adresse: _addressCtrl.text.trim(),
      siteWeb: _websiteCtrl.text.trim(),
      description: _descriptionCtrl.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil mis à jour'),
        backgroundColor: AppColors.success,
      ),
    );
    Navigator.pop(context);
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
                'Ces informations sont visibles par les étudiants.',
                style: AppTextStyles.body.copyWith(color: AppColors.slate),
              ),
              const SizedBox(height: AppSpacing.section),

              AppTextField(
                label: "Nom de l'entreprise",
                icon: Icons.apartment,
                hint: 'Ex. Atlas Digital',
                controller: _nameCtrl,
                validator: Validators.required(
                  "Le nom de l'entreprise est obligatoire",
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppDropdownField(
                      label: 'Secteur',
                      value: _sector,
                      items: ReferenceData.secteurs,
                      onChanged: (value) => setState(() => _sector = value),
                      validator: (v) => v == null ? 'Choisir un secteur' : null,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppTextField(
                      label: 'Ville',
                      hint: 'Casablanca',
                      controller: _cityCtrl,
                      validator: Validators.required('Ville obligatoire'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                label: 'Nom du recruteur',
                icon: Icons.badge_outlined,
                hint: 'Prénom Nom',
                controller: _recruiterCtrl,
                validator: Validators.required('Nom du recruteur obligatoire'),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                label: 'Téléphone',
                icon: Icons.phone,
                hint: '+212 6 00 00 00 00',
                keyboardType: TextInputType.phone,
                controller: _phoneCtrl,
                validator: Validators.phone,
              ),
              const SizedBox(height: AppSpacing.xl),

              AppTextField(
                key: ValueKey(email),
                label: 'E-mail professionnel',
                icon: Icons.mail_outline,
                initialValue: email,
                readOnly: true,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                label: 'Adresse (optionnel)',
                icon: Icons.place_outlined,
                hint: '12 Boulevard Anfa',
                controller: _addressCtrl,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                label: 'Site web (optionnel)',
                icon: Icons.language,
                hint: 'www.entreprise.ma',
                keyboardType: TextInputType.url,
                controller: _websiteCtrl,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                label: 'Description (optionnel)',
                hint: 'Présentez votre entreprise en quelques lignes…',
                maxLines: 4,
                controller: _descriptionCtrl,
              ),
              const SizedBox(height: AppSpacing.section),
              PrimaryButton(label: 'Enregistrer', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
