import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/auth_type_toggle.dart'; // Import the new widget
import '../student/student_main_screen.dart';
import 'welcome_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  UserType _selectedType = UserType.student;
  bool _isLoading = false; // To prevent multiple clicks

  Future<void> _submit() async {
    FocusScope.of(context).unfocus(); // Hide keyboard
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final auth = context.read<AuthProvider>();

    try {
      final err = auth.login(
        _emailCtrl.text.trim(),
        _passCtrl.text,
        _selectedType,
      );

      if (err != null) {
        _showError(err);
        return;
      }

      // Verify user type to prevent Students from logging into Entreprise space
      if (auth.currentUser?.type != _selectedType) {
        _showError(
          "Ce compte n'est pas un compte ${_selectedType == UserType.student ? 'Étudiant' : 'Entreprise'}.",
        );
        auth.logout(); // Log out immediately if type mismatches
        return;
      }

      // Navigate based on type
      if (_selectedType == UserType.student) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const StudentMainScreen()),
        );
      } else {
        // TODO: Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const EntrepriseMainScreen()));
        _showError("Espace Entreprise en construction...");
      }
    } catch (_) {
      _showError('Email ou mot de passe incorrect');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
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
                // Back Button
                // Back Button
                GestureDetector(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (route) => false, // Clears all previous screens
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
                  'Bon retour !',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Connectez-vous à votre espace pour continuer.', // General text
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 24),

                // Reusable Toggle Widget
                AuthTypeToggle(
                  selectedType: _selectedType,
                  onChanged: (type) => setState(() => _selectedType = type),
                ),
                const SizedBox(height: 24),

                // Fields
                _buildLabel('E-mail'),
                _buildTextField(
                  _emailCtrl,
                  'prenom.nom@exemple.com',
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
                const SizedBox(height: 24),

                // Login Button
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
                              "Se connecter",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  ),
                ),
                const SizedBox(height: 24),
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
        suffixIcon:
            isPass
                ? const Icon(Icons.visibility_off, color: Colors.grey, size: 20)
                : null,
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
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
      ),
      validator: (v) {
        if (v == null || v.trim().isEmpty) {
          return 'Ce champ est requis';
        }
        // Removed the '@' check so custom emails like 'emailentr' work
        if (isPass && v.length < 6) {
          return 'Au moins 6 caractères';
        }
        return null;
      },
    );
  }
}
