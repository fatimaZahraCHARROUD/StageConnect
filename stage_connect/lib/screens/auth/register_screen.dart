import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/reference_data.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../theme.dart';
import '../../utils/validators.dart';
import '../../widgets/common/app_text_field.dart';
import '../../widgets/common/circle_back_button.dart';
import '../../widgets/common/pill_chip.dart';
import '../../widgets/common/primary_button.dart';
import '../../widgets/common/role_toggle.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  final UserType initialType;

  const RegisterScreen({super.key, this.initialType = UserType.student});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  late UserType _type = widget.initialType;
  bool _acceptedTerms = false;
  bool _isLoading = false;

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  final _cityCtrl = TextEditingController();
  final _recruiterCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String? _sector;

  final _schoolCtrl = TextEditingController();
  String _year = '2e année';
  String? _domain;

  bool get _isCompany => _type == UserType.entreprise;

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _emailCtrl,
      _passCtrl,
      _confirmCtrl,
      _cityCtrl,
      _recruiterCtrl,
      _phoneCtrl,
      _schoolCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    if (!_acceptedTerms) {
      _showMessage('Veuillez accepter les conditions', isError: true);
      return;
    }

    setState(() => _isLoading = true);
    final error = context.read<AuthProvider>().register(
      nom: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
      type: _type,
      ecole: _isCompany ? null : _schoolCtrl.text.trim(),
      annee: _isCompany ? null : _year,
      domaine: _isCompany ? null : _domain,
      secteur: _isCompany ? _sector : null,
      ville: _isCompany ? _cityCtrl.text.trim() : null,
      nomRecruteur: _isCompany ? _recruiterCtrl.text.trim() : null,
      telephone: _isCompany ? _phoneCtrl.text.trim() : null,
    );
    setState(() => _isLoading = false);

    if (error != null) {
      _showMessage(error, isError: true);
      return;
    }

    _showMessage('Compte créé avec succès', isSuccess: true);
    
  }

  void _showMessage(
    String message, {
    bool isError = false,
    bool isSuccess = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            isError
                ? AppColors.error
                : (isSuccess ? AppColors.success : AppColors.ink),
      ),
    );
  }

  void _showTerms(String title) {
    showDialog<void>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            backgroundColor: AppColors.white,
            title: Text(title),
            content: const Text(
              'StageConnect est un projet étudiant de démonstration. '
              'Les données saisies restent sur votre appareil et sont effacées '
              'à la fermeture de l\'application.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Fermer'),
              ),
            ],
          ),
    );
  }

  void _changeType(UserType type) {
    if (_type == type) return;

    // Clear previous validation errors
    _formKey.currentState?.reset();

    setState(() {
      _type = type;

      _nameCtrl.clear();
      _emailCtrl.clear();
      _passCtrl.clear();
      _confirmCtrl.clear();

      _acceptedTerms = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: AppSpacing.screen,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: CircleBackButton(),
                ),
                const SizedBox(height: AppSpacing.lg),

                Align(
                  alignment: Alignment.centerLeft,
                  child: PillChip(
                    label: _isCompany ? 'Espace entreprise' : 'Espace étudiant',
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Créer un compte',
                  style: AppTextStyles.screenTitle.copyWith(fontSize: 34),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _isCompany
                      ? 'Publie tes offres et recrute tes stagiaires.'
                      : 'Trouve et suis tes stages en un seul endroit.',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.slate,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: AppSpacing.section),

                RoleToggle(value: _type, onChanged: _changeType),
                const SizedBox(height: AppSpacing.sm),

                if (_isCompany) ..._companyFields() else ..._studentFields(),

                AppTextField(
                  label: 'Mot de passe',
                  hint: '*****',
                  icon: Icons.lock,
                  isPassword: true,
                  controller: _passCtrl,
                  validator: Validators.password,
                ),
                const SizedBox(height: AppSpacing.xl),
                AppTextField(
                  label: 'Confirmer le mot de passe',
                  icon: Icons.lock,
                  hint: '*****',
                  isPassword: true,
                  controller: _confirmCtrl,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirmez le mot de passe';
                    }
                    if (value != _passCtrl.text) {
                      return 'Les mots de passe ne correspondent pas';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                _termsCheckbox(),
                const SizedBox(height: AppSpacing.section),
                PrimaryButton(
                  label:
                      _isCompany
                          ? "Créer l'espace entreprise"
                          : "Créer l'espace étudiant",
                  isLoading: _isLoading,
                  onPressed: _submit,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Déjà un compte ?',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.slate,
                      ),
                    ),
                    TextButton(
                      onPressed:
                          () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LoginScreen(initialType: _type),
                            ),
                          ),
                      child: Text(
                        'Se connecter',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.coral,
                          fontWeight: AppFonts.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _companyFields() => [
    AppTextField(
      label: "Nom de l'entreprise",
      icon: Icons.apartment,
      hint: 'Ex. Atlas Digital',
      controller: _nameCtrl,
      validator: Validators.required("Le nom de l'entreprise est obligatoire"),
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
      icon: Icons.badge,
      hint: 'Prénom Nom',
      controller: _recruiterCtrl,
      validator: Validators.required('Nom du recruteur obligatoire'),
    ),
    const SizedBox(height: AppSpacing.xl),
    AppTextField(
      label: 'E-mail professionnel',
      icon: Icons.mail_outline,
      hint: 'rh@entreprise.ma',
      keyboardType: TextInputType.emailAddress,
      controller: _emailCtrl,
      validator: Validators.email,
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
  ];

  List<Widget> _studentFields() => [
    AppTextField(
      label: 'Nom complet',
      icon: Icons.person_outline,
      hint: 'Prénom Nom',
      controller: _nameCtrl,
      validator: Validators.required('Le nom est obligatoire'),
    ),
    const SizedBox(height: AppSpacing.xl),
    AppTextField(
      label: 'E-mail',
      icon: Icons.mail_outline,
      hint: 'prenom.nom@enlad.ma',
      keyboardType: TextInputType.emailAddress,
      controller: _emailCtrl,
      validator: Validators.email,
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
    const FieldLabel('Année du cycle ingénieur'),
    Row(
      children: [
        for (final year in ReferenceData.annees)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: _yearChip(year),
            ),
          ),
      ],
    ),
    const SizedBox(height: AppSpacing.xl),
    AppDropdownField(
      label: 'Domaine recherché',
      hint: 'Choisir un domaine',
      value: _domain,
      items: ReferenceData.domaines,
      onChanged: (value) => setState(() => _domain = value),
      validator: (v) => v == null ? 'Veuillez choisir un domaine' : null,
    ),
    const SizedBox(height: AppSpacing.xl),
  ];

  Widget _yearChip(String year) {
    final selected = _year == year;
    return GestureDetector(
      onTap: () => setState(() => _year = year),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.white,
          borderRadius: AppRadius.pillBR,
          boxShadow: selected ? null : AppShadows.soft,
        ),
        child: Text(
          year,
          style: AppTextStyles.label.copyWith(
            color: selected ? AppColors.white : AppColors.slate,
          ),
        ),
      ),
    );
  }

  Widget _termsCheckbox() {
    final linkStyle = AppTextStyles.body.copyWith(
      color: AppColors.coral,
      fontWeight: AppFonts.bold,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: _acceptedTerms,
          onChanged: (v) => setState(() => _acceptedTerms = v ?? false),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text.rich(
              TextSpan(
                style: AppTextStyles.body,
                children: [
                  const TextSpan(text: "J'accepte les "),
                  TextSpan(
                    text: "conditions d'utilisation",
                    style: linkStyle,
                    recognizer:
                        TapGestureRecognizer()
                          ..onTap =
                              () => _showTerms("Conditions d'utilisation"),
                  ),
                  const TextSpan(text: ' et la '),
                  TextSpan(
                    text: 'politique de confidentialité',
                    style: linkStyle,
                    recognizer:
                        TapGestureRecognizer()
                          ..onTap =
                              () => _showTerms('Politique de confidentialité'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
