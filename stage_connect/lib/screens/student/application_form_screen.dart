import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/offer.dart';
import '../../providers/application_provider.dart';
import '../../providers/auth_provider.dart';
import '../../style_guide.dart';
import '../../widgets/sc_widgets.dart';

class ApplicationFormScreen extends StatefulWidget {
  final Offer offer;
  const ApplicationFormScreen({super.key, required this.offer});

  @override
  State<ApplicationFormScreen> createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneCtrl = TextEditingController();
  final _lettreCtrl = TextEditingController();
  String? _cvNom;
  bool _sending = false;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _lettreCtrl.dispose();
    super.dispose();
  }

  // TODO: remplacer par file_picker (flutter pub add file_picker) pour un vrai CV.
  void _attachCv() {
    final nom = context.read<AuthProvider>().currentUser?.nom ?? 'etudiant';
    setState(() => _cvNom = 'CV_${nom.trim().replaceAll(' ', '_')}.pdf');
  }

  void _snack(String msg, {Color color = SC.erreur}) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    if (_cvNom == null) {
      _snack('Veuillez joindre votre CV.');
      return;
    }

    setState(() => _sending = true);
    await Future.delayed(
      const Duration(milliseconds: 600),
    ); // simulation réseau
    if (!mounted) return;

    final err = context.read<ApplicationProvider>().postuler(
      offer: widget.offer,
      telephone: _phoneCtrl.text.trim(),
      lettreMotivation: _lettreCtrl.text.trim(),
      cvNom: _cvNom!,
    );

    if (err != null) {
      setState(() => _sending = false);
      _snack(err);
      return;
    }

    _snack('Candidature envoyée avec succès !', color: SC.succes);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final offer = widget.offer;

    return Scaffold(
      backgroundColor: SC.ivoire,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            SC.margeEcran,
            16,
            SC.margeEcran,
            SC.margeEcran,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SCBackButton(),
                const SizedBox(height: 20),
                const Text('Postuler', style: SC.titreEcran),
                const SizedBox(height: 16),

                // Résumé de l'offre
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: SC.encre,
                    borderRadius: BorderRadius.circular(SC.rCarte),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              offer.title,
                              style: const TextStyle(
                                color: SC.blanc,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${offer.company} • ${offer.location}',
                              style: const TextStyle(
                                color: SC.ardoise,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SCBadge(text: offer.type),
                    ],
                  ),
                ),
                const SizedBox(height: SC.sectionGap),

                const Text('Vos informations', style: SC.titreSection),
                const SizedBox(height: 16),

                // Infos du profil (lecture seule)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: SC.blanc,
                    borderRadius: BorderRadius.circular(SC.rChamp),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user?.nom ?? '-', style: SC.libelle),
                      const SizedBox(height: 4),
                      Text(user?.email ?? '-', style: SC.aide),
                      if (user?.ecole != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${user!.ecole} • ${user.annee ?? ''}',
                          style: SC.aide,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                SCField(
                  label: 'Téléphone',
                  controller: _phoneCtrl,
                  hint: '06 12 34 56 78',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: (v) {
                    final digits = (v ?? '').replaceAll(RegExp(r'\D'), '');
                    if (digits.isEmpty) return 'Ce champ est obligatoire';
                    if (digits.length < 9) return 'Numéro invalide';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                SCField(
                  label: 'Lettre de motivation',
                  controller: _lettreCtrl,
                  hint: 'Expliquez pourquoi ce stage vous intéresse...',
                  maxLines: 6,
                  validator: (v) {
                    final t = (v ?? '').trim();
                    if (t.isEmpty) return 'Ce champ est obligatoire';
                    if (t.length < 30) return 'Au moins 30 caractères';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                const Text('CV', style: SC.libelle),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _attachCv,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: SC.blanc,
                      borderRadius: BorderRadius.circular(SC.rChamp),
                      border: Border.all(
                        color: _cvNom == null ? SC.pechePale : SC.corail,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _cvNom == null
                              ? Icons.upload_file_outlined
                              : Icons.description_outlined,
                          color: SC.corail,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _cvNom ?? 'Joindre mon CV (PDF)',
                            style: TextStyle(
                              color: _cvNom == null ? SC.ardoise : SC.encre,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        if (_cvNom != null)
                          GestureDetector(
                            onTap: () => setState(() => _cvNom = null),
                            child: const Icon(
                              Icons.close,
                              size: 18,
                              color: SC.ardoise,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: SC.sectionGap),

                SCButton(
                  label: 'Envoyer ma candidature',
                  loading: _sending,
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
