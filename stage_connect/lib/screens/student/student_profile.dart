import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../auth/login_screen.dart';

class StudentProfile extends StatefulWidget {
  final VoidCallback onBackToHome;
  const StudentProfile({super.key, required this.onBackToHome});

  @override
  State<StudentProfile> createState() => _StudentProfileState();
}

class _StudentProfileState extends State<StudentProfile> {
  bool _isEditing = false;

  final TextEditingController _nomCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();

  List<String> _tempCompetences = [];
  List<String> _tempLangues = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final user = context.read<AuthProvider>().currentUser;

    // On met à jour les contrôleurs et les listes à chaque chargement
    if (user != null) {
      _nomCtrl.text = user.nom;
      _descCtrl.text = user.description ?? '';
      _tempCompetences = List.from(user.competences);
      _tempLangues = List.from(user.langues);
    }
  }

  @override
  void dispose() {
    _nomCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _handleFloatingButton() {
    if (_isEditing) {
      context.read<AuthProvider>().updateProfile(
        nom: _nomCtrl.text,
        description: _descCtrl.text,
        competences: _tempCompetences,
        langues: _tempLangues,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil mis à jour avec succès !'),
          backgroundColor: Colors.green,
        ),
      );
    }
    setState(() => _isEditing = !_isEditing);
  }

  void _showAddItemDialog({required bool isSkill}) {
    final textCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            isSkill ? 'Ajouter une compétence' : 'Ajouter une langue',
          ),
          content: TextField(
            controller: textCtrl,
            decoration: InputDecoration(
              hintText: isSkill ? 'Ex: React Native' : 'Ex: Espagnol',
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                if (textCtrl.text.trim().isNotEmpty) {
                  setState(() {
                    if (isSkill) {
                      _tempCompetences.add(textCtrl.text.trim());
                    } else {
                      _tempLangues.add(textCtrl.text.trim());
                    }
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Déconnexion'),
          content: const Text('Voulez-vous vraiment vous déconnecter ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Annuler',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                context.read<AuthProvider>().logout();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              child: const Text(
                'Se déconnecter',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    if (user == null) {
      return const Scaffold(body: Center(child: Text("Erreur")));
    }

    String initials = "ET";
    if (user.nom.isNotEmpty) {
      final parts = user.nom.trim().split(' ');
      initials =
          parts.length > 1
              ? '${parts[0][0]}${parts[1][0]}'.toUpperCase()
              : parts[0][0].toUpperCase();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. BANNIÈRE ORANGE
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 200,
                      child: CustomPaint(
                        painter: OrangeDiagonalPainter(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 50,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: widget.onBackToHome,
                                child: const CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 20,
                                  child: Icon(
                                    Icons.arrow_back,
                                    color: Colors.black,
                                    size: 20,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: _handleLogout,
                                child: const CircleAvatar(
                                  backgroundColor: Color(0xFF2D2D2D),
                                  radius: 20,
                                  child: Icon(
                                    Icons.logout,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -45,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: const Color(0xFFFDE8DF),
                          child: Text(
                            initials,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 60),

                // 2. NOM
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child:
                      _isEditing
                          ? TextField(
                            controller: _nomCtrl,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                          : Text(
                            user.nom,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                ),
                const SizedBox(height: 8),
                Text(
                  user.domaine != null && user.domaine!.isNotEmpty
                      ? 'Recherche un stage en ${user.domaine}'
                      : 'Étudiant • Passionné',
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 24),

                // 3. CARTES D'INFOS
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoCard(
                        Icons.school_outlined,
                        'École',
                        user.ecole ?? 'Non renseigné',
                      ),
                      _buildInfoCard(
                        Icons.menu_book_outlined,
                        'Niveau',
                        user.annee ?? 'Non renseigné',
                      ),
                      _buildInfoCard(
                        Icons.category_outlined,
                        'Domaine',
                        user.domaine ?? 'Non renseigné',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // 4. À PROPOS DE MOI
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'À propos de moi',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _isEditing
                          ? TextField(
                            controller: _descCtrl,
                            maxLines: 4,
                            decoration: const InputDecoration(
                              hintText: "Écrivez une courte description...",
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.all(12),
                            ),
                          )
                          : Text(
                            _descCtrl.text.isEmpty
                                ? 'Aucune description ajoutée pour le moment.'
                                : _descCtrl.text,
                            style: TextStyle(
                              color:
                                  _descCtrl.text.isEmpty
                                      ? Colors.grey.shade400
                                      : Colors.grey,
                              height: 1.5,
                              fontSize: 13,
                            ),
                          ),
                      const SizedBox(height: 32),

                      // 5. COMPÉTENCES
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Mes compétences',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (_isEditing)
                            GestureDetector(
                              onTap: () => _showAddItemDialog(isSkill: true),
                              child: const Icon(
                                Icons.add_circle,
                                color: Color(0xFFF7B286),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _tempCompetences.isEmpty
                          ? const Text(
                            'Aucune compétence ajoutée.',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          )
                          : Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children:
                                _tempCompetences
                                    .map(
                                      (comp) =>
                                          _buildSkillChip(comp, isSkill: true),
                                    )
                                    .toList(),
                          ),
                      const SizedBox(height: 32),

                      // 6. LANGUES
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Langues',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (_isEditing)
                            GestureDetector(
                              onTap: () => _showAddItemDialog(isSkill: false),
                              child: const Icon(
                                Icons.add_circle,
                                color: Color(0xFFF7B286),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _tempLangues.isEmpty
                          ? const Text(
                            'Aucune langue ajoutée.',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          )
                          : Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children:
                                _tempLangues
                                    .map(
                                      (lang) =>
                                          _buildSkillChip(lang, isSkill: false),
                                    )
                                    .toList(),
                          ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // BOUTON FLOTTANT
          Positioned(
            bottom: 20,
            right: 20,
            child: GestureDetector(
              onTap: _handleFloatingButton,
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: _isEditing ? Colors.green : const Color(0xFFF7B286),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (_isEditing
                              ? Colors.green
                              : const Color(0xFFF7B286))
                          .withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Icon(
                  _isEditing ? Icons.check : Icons.edit,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Container(
      width: 100,
      height: 110, // <-- HAUTEUR FIXE AJOUTÉE ICI
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center, // <-- Centre le contenu verticalement
        children: [
          Icon(icon, color: const Color(0xFFE59A73), size: 22),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 4),
          // Expanded permet au texte de prendre la place restante
          // et de se centrer si la valeur est courte
          Expanded(
            child: Center(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                maxLines: 2, // Maximum 2 lignes
                overflow:
                    TextOverflow.ellipsis, // Ajoute "..." si c'est trop long
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String text, {required bool isSkill}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
          if (_isEditing) ...[
            const SizedBox(width: 6),
            GestureDetector(
              onTap: () {
                setState(() {
                  if (isSkill) {
                    _tempCompetences.remove(text);
                  } else {
                    _tempLangues.remove(text);
                  }
                });
              },
              child: const Icon(Icons.close, size: 14, color: Colors.red),
            ),
          ],
        ],
      ),
    );
  }
}

class OrangeDiagonalPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = const Color(0xFFF7B286)
          ..style = PaintingStyle.fill;
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height * 0.6);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
