import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../theme.dart';
import '../../utils/validators.dart';
import '../../widgets/common/app_text_field.dart';
import '../../widgets/common/circle_back_button.dart';
import '../../widgets/common/pill_chip.dart';
import '../../widgets/common/primary_button.dart';
import '../../widgets/common/role_toggle.dart';
import 'register_screen.dart';
import 'welcome_screen.dart';

class LoginScreen extends StatefulWidget {
  final UserType initialType;

  const LoginScreen({super.key, this.initialType = UserType.student});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  late UserType _selectedType = widget.initialType;
  bool _rememberMe = true;
  bool _isLoading = false;

  bool get _isCompany => _selectedType == UserType.entreprise;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final error = context.read<AuthProvider>().login(
      _emailCtrl.text.trim(),
      _passCtrl.text,
      _selectedType,
    );
    setState(() => _isLoading = false);

    if (error != null) {
      _showMessage(
        error.startsWith('Ce compte')
            ? error
            : 'Email ou mot de passe incorrect',
        isError: true,
      );
      return;
    }

  }

  void _changeType(UserType type) {
    if (_selectedType == type) return;

    // Réinitialiser les erreurs de validation
    _formKey.currentState?.reset();

    setState(() {
      _selectedType = type;

      // Vider les champs
      _emailCtrl.clear();
      _passCtrl.clear();

      // Réinitialiser les options
      _rememberMe = true;
      _isLoading = false;
    });

    // Fermer les anciens messages d'erreur
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  void _comingSoon() => _showMessage('Fonctionnalité bientôt disponible');

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.error : AppColors.ink,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: AppSpacing.screen,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleBackButton(
                  onPressed:
                      () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WelcomeScreen(),
                        ),
                        (route) => false,
                      ),
                ),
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
                'Bon retour !',
                style: AppTextStyles.screenTitle.copyWith(fontSize: 34),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                _isCompany
                    ? 'Connecte-toi pour gérer tes offres et tes candidatures.'
                    : 'Connecte-toi pour trouver et suivre tes stages.',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.slate,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: AppSpacing.section),
              RoleToggle(value: _selectedType, onChanged: _changeType),
              const SizedBox(height: AppSpacing.section),
              AppTextField(
                label: _isCompany ? 'E-mail professionnel' : 'E-mail',
                hint:
                    _isCompany ? 'rh@entreprise.ma' : 'prenom.nom@exemple.com',
                icon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
                controller: _emailCtrl,
                validator: Validators.required("L'e-mail est obligatoire"),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppTextField(
                label: 'Mot de passe',
                hint: '*******',
                icon: Icons.lock,
                isPassword: true,
                controller: _passCtrl,
                validator: Validators.required('Mot de passe obligatoire'),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: _rememberMe,
                      onChanged:
                          (v) => setState(() => _rememberMe = v ?? false),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  const Expanded(
                    child: Text(
                      'Se souvenir de moi',
                      style: AppTextStyles.body,
                    ),
                  ),
                  TextButton(
                    onPressed: _comingSoon,
                    child: const Text('Mot de passe oublié ?'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              PrimaryButton(
                label:
                    _isCompany
                        ? "Se connecter à l'espace entreprise"
                        : "Se connecter à l'espace étudiant",
                isLoading: _isLoading,
                onPressed: _submit,
              ),
              const SizedBox(height: AppSpacing.section),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: Text(
                      'ou',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.slate,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: AppSpacing.section),
              Row(
                children: [
                  Expanded(
                    child: SocialButton(
                      label: 'Google',
                      icon: Text(
                        'G',
                        style: AppTextStyles.sectionTitle.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      onPressed: _comingSoon,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: SocialButton(
                      label: 'Apple',
                      icon: const Icon(
                        Icons.apple,
                        color: AppColors.ink,
                        size: 26,
                      ),
                      onPressed: _comingSoon,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.section),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    _isCompany
                        ? "Pas encore de compte ?"
                        : 'Pas encore de compte ?',
                    style: AppTextStyles.body.copyWith(color: AppColors.slate),
                  ),
                  TextButton(
                    onPressed:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    RegisterScreen(initialType: _selectedType),
                          ),
                        ),
                    child: Text(
                      'Créer un compte',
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
    );
  }
}
