import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/models/candidature.dart';
import '../../models/offre.dart';
import '../../providers/auth_provider.dart';
import '../../providers/candidature_provider.dart';
import '../../theme.dart';
import '../../utils/validators.dart';
import '../../widgets/common/app_text_field.dart';
import '../../widgets/common/circle_back_button.dart';
import '../../widgets/common/pill_chip.dart';
import '../../widgets/common/primary_button.dart';

class ApplicationFormScreen extends StatefulWidget {
  final Offre offre;
  final Candidature? candidature; // ✅ null = création, non-null = édition

  const ApplicationFormScreen({
    super.key,
    required this.offre,
    this.candidature,
  });

  @override
  State<ApplicationFormScreen> createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _lettreCtrl;
  bool _sending = false;

  bool get _editing => widget.candidature != null;

  @override
  void initState() {
    super.initState();
    // Pré-remplir si édition
    final c = widget.candidature;
    _phoneCtrl = TextEditingController(text: c?.telephone ?? '');
    _lettreCtrl = TextEditingController(text: c?.lettreMotivation ?? '');
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _lettreCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _sending = true);
    final provider = context.read<CandidatureProvider>();

    String? err;

    if (_editing) {
      //edit
      provider.updateCandidature(
        id: widget.candidature!.id,
        telephone: _phoneCtrl.text.trim(),
        lettreMotivation: _lettreCtrl.text.trim(),
      );
    } else {
      // postuler
      final user = context.read<AuthProvider>().currentUser;
      err = provider.postuler(
        offre: widget.offre,
        etudiantId: user?.id ?? '',
        etudiantNom: user?.nom ?? 'Étudiant',
        telephone: _phoneCtrl.text.trim(),
        lettreMotivation: _lettreCtrl.text.trim(),
      );
    }

    setState(() => _sending = false);

    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err), backgroundColor: AppColors.error),
      );
      return;
    }

    
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final offre = widget.offre;

    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screen,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleBackButton(),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  _editing ? 'Modifier ma candidature' : 'Postuler',
                  style: AppTextStyles.screenTitle,
                ),
                const SizedBox(height: AppSpacing.lg),

                // Résumé de l'offre 
                Container(
                  padding: AppSpacing.card,
                  decoration: const BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: AppRadius.cardBR,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              offre.titre,
                              style: AppTextStyles.label.copyWith(
                                color: AppColors.white,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              '${offre.entreprise} • ${offre.ville}',
                              style: AppTextStyles.help,
                            ),
                          ],
                        ),
                      ),
                      PillChip(label: offre.type),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.section),

                const Text(
                  'Vos informations',
                  style: AppTextStyles.sectionTitle,
                ),
                const SizedBox(height: AppSpacing.md),
                Container(
                  width: double.infinity,
                  padding: AppSpacing.card,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: AppRadius.fieldBR,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user?.nom ?? '-', style: AppTextStyles.label),
                      const SizedBox(height: AppSpacing.xs),
                      Text(user?.email ?? '-', style: AppTextStyles.help),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                AppTextField(
                  label: 'Téléphone',
                  hint: '06 12 34 56 78',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  controller: _phoneCtrl,
                  validator: Validators.phone,
                ),
                const SizedBox(height: AppSpacing.lg),

                AppTextField(
                  label: 'Lettre de motivation',
                  hint: 'Expliquez pourquoi ce stage vous intéresse...',
                  maxLines: 6,
                  controller: _lettreCtrl,
                  validator: Validators.required('Ce champ est obligatoire'),
                ),
                const SizedBox(height: AppSpacing.section),

                PrimaryButton(
                  label:
                      _editing
                          ? 'Enregistrer les modifications'
                          : 'Envoyer ma candidature',
                  isLoading: _sending,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
