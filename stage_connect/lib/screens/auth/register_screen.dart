import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/auth_type_toggle.dart';
import 'welcome_screen.dart';
import '../student/student_main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  // Contrôleurs spécifiques
  final _ecoleCtrl = TextEditingController();
  final _secteurCtrl = TextEditingController();

  UserType _type = UserType.student;
  String _annee = '2e année';
  String? _selectedDomaine; // Variable pour le Dropdown du domaine
  bool _isLoading = false;

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final err = context.read<AuthProvider>().register(
      nom: _nomCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
      type: _type,
      // Attributs Etudiant
      ecole: _type == UserType.student ? _ecoleCtrl.text : null,
      annee: _type == UserType.student ? _annee : null,
      domaine:
          _type == UserType.student
              ? _selectedDomaine
              : null, // On envoie le domaine sélectionné
      // Attributs Entreprise
      secteur: _type == UserType.entreprise ? _secteurCtrl.text : null,
    );

    setState(() => _isLoading = false);

    if (err != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(err), backgroundColor: Colors.red));
    } else {
      // Succès : On redirige vers le dashboard étudiant
      if (_type == UserType.student) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const StudentMainScreen()),
          (route) => false,
        );
      } else {
        _showError("Compte entreprise créé ! (Dashboard en construction)");
      }
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.green));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bouton Retour
                GestureDetector(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (route) => false,
                    );
                  },
                  child: const CircleAvatar(
                    backgroundColor: Color(0xFFF5F5F5),
                    radius: 18,
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                const Text(
                  'Créer un\ncompte',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Trouve et suis tes stages\nen un seul endroit.',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 24),

                // Widget Toggle réutilisable
                AuthTypeToggle(
                  selectedType: _type,
                  onChanged: (type) => setState(() => _type = type),
                ),
                const SizedBox(height: 24),

                // ================= FORMULAIRE ÉTUDIANT =================
                if (_type == UserType.student) ...[
                  _buildLabel('Nom complet'),
                  _buildTextField(_nomCtrl, 'Prénom Nom', Icons.person_outline),
                  const SizedBox(height: 16),

                  _buildLabel('E-mail'),
                  _buildTextField(
                    _emailCtrl,
                    'prenom.nom@enlad.ma',
                    Icons.email_outlined,
                    isEmail: true,
                  ),
                  const SizedBox(height: 16),

                  _buildLabel('École'),
                  _buildTextField(
                    _ecoleCtrl,
                    'ENIAD Berkane',
                    Icons.account_balance_outlined,
                  ),
                  const SizedBox(height: 16),

                  _buildLabel('Année du cycle ingénieur'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildYearChip('1re année'),
                      _buildYearChip('2e année'),
                      _buildYearChip('3e année'),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // DROPDOWN POUR LE DOMAINE
                  _buildLabel('Domaine recherché'),
                  DropdownButtonFormField<String>(
                    value: _selectedDomaine,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.grey,
                    ),
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.category_outlined,
                        color: Colors.grey,
                        size: 20,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF8F9FA),
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 1,
                        ),
                      ),
                    ),
                    hint: const Text(
                      'Choisir un domaine',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    items:
                        [
                          'Développement Mobile',
                          'Développement Web',
                          'Data & IA',
                          'Cybersécurité',
                          'Réseaux & Cloud',
                          'UI/UX Design',
                        ].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedDomaine = newValue;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez choisir un domaine';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  _buildLabel('Mot de passe'),
                  _buildTextField(
                    _passCtrl,
                    '********',
                    Icons.lock_outline,
                    isPass: true,
                  ),
                ]
                // ================= FORMULAIRE ENTREPRISE =================
                else ...[
                  _buildLabel('Nom de l\'entreprise'),
                  _buildTextField(_nomCtrl, 'TechCorp', Icons.business),
                  const SizedBox(height: 16),

                  _buildLabel('Secteur d\'activité'),
                  _buildTextField(
                    _secteurCtrl,
                    'Ex: Informatique, Finance...',
                    Icons.work_outline,
                  ),
                  const SizedBox(height: 16),

                  _buildLabel('E-mail professionnel'),
                  _buildTextField(
                    _emailCtrl,
                    'contact@techcorp.ma',
                    Icons.email_outlined,
                    isEmail: true,
                  ),
                  const SizedBox(height: 16),

                  _buildLabel('Mot de passe'),
                  _buildTextField(
                    _passCtrl,
                    '********',
                    Icons.lock_outline,
                    isPass: true,
                  ),
                ],

                const SizedBox(height: 32),

                // Bouton S'inscrire
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF7B286),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: _isLoading ? null : _submit,
                    child:
                        _isLoading
                            ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                            : const Text(
                              "S'inscrire",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 13,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    IconData icon, {
    bool isEmail = false,
    bool isPass = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPass,
      keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
        prefixIcon: Icon(icon, color: Colors.grey, size: 20),
        filled: true,
        fillColor: const Color(0xFFF8F9FA),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
      ),
      validator: (v) {
        // Tous les champs sont obligatoires
        if (v == null || v.trim().isEmpty) {
          return 'Ce champ est obligatoire';
        }
        if (isPass && v.length < 6) {
          return 'Au moins 6 caractères';
        }
        return null;
      },
    );
  }

  Widget _buildYearChip(String title) {
    bool isSelected = _annee == title;
    return GestureDetector(
      onTap: () => setState(() => _annee = title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1E1E1E) : const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade600,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
