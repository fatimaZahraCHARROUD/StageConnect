import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class StudentDashboard extends StatelessWidget {
  final VoidCallback onProfileTap;

  const StudentDashboard({super.key, required this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= HEADER =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bonjour ${user?.nom.split(' ')[0] ?? 'Étudiant'} 👋',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Trouve ton\nstage idéal',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: onProfileTap,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFDE8DF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: Color(0xFFE59A73),
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ================= SEARCH BAR =================
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey.shade500),
                          const SizedBox(width: 12),
                          Text(
                            'Rechercher un stage, une entreprise...',
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2D2D2D),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.tune,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ================= BANNER =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7B286),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              '5 PFE disponibles',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Saison des PFE\n2026 - 2027',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                              color: Color(0xFF2D2D2D),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: const [
                              Text(
                                'Explorer les 10 offres',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.arrow_forward, size: 16),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.school, size: 80, color: Colors.white54),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ================= MES CANDIDATURES =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mes candidatures',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Suivi',
                      style: TextStyle(color: Color(0xFFE59A73)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusCard(
                    '1',
                    'Envoyée',
                    const Color(0xFFE3F2FD),
                    const Color(0xFF64B5F6),
                    Icons.send,
                  ),
                  _buildStatusCard(
                    '1',
                    'Entretien',
                    const Color(0xFFFFF3E0),
                    const Color(0xFFFFB74D),
                    Icons.people,
                  ),
                  _buildStatusCard(
                    '0',
                    'Acceptée',
                    const Color(0xFFE8F5E9),
                    const Color(0xFF81C784),
                    Icons.check_circle,
                  ),
                  _buildStatusCard(
                    '1',
                    'Refusée',
                    const Color(0xFFFFEBEE),
                    const Color(0xFFE57373),
                    Icons.cancel,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ================= DOMAINES =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Domaines',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Tout voir',
                      style: TextStyle(color: Color(0xFFE59A73)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // J'ai ajusté les tailles ici (width: 105, height: 110)
                    _buildDomainCard(
                      'Développement\nmobile',
                      Icons.phone_android,
                      const Color(0xFFFDE8DF),
                      const Color(0xFFE59A73),
                    ),
                    _buildDomainCard(
                      'Web',
                      Icons.language,
                      const Color(0xFFE3F2FD),
                      const Color(0xFF64B5F6),
                    ),
                    _buildDomainCard(
                      'Data & IA',
                      Icons.analytics,
                      const Color(0xFFF3E5F5),
                      const Color(0xFFBA68C8),
                    ),
                    _buildDomainCard(
                      'Design UX/UI',
                      Icons.design_services,
                      const Color(0xFFFFF3E0),
                      const Color(0xFFFFB74D),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ================= OFFRES RÉCENTES =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Offres récentes',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Tout voir',
                      style: TextStyle(color: Color(0xFFE59A73)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Carte Offre 1
              _buildRecentOfferCard(
                title: 'Développeur Mobile Flutter',
                company: 'TechCorp',
                location: 'Casablanca',
                type: 'Stage PFE',
                iconColor: Colors.blue,
              ),
              const SizedBox(height: 12),

              // Carte Offre 2
              _buildRecentOfferCard(
                title: 'Data Analyst Junior',
                company: 'DataMind',
                location: 'Rabat',
                type: 'Stage d\'été',
                iconColor: Colors.purple,
              ),

              // IMPORTANT: Espace en bas pour ne pas cacher les cartes sous la Navigation Bar
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGETS HELPERS ---

  Widget _buildStatusCard(
    String count,
    String label,
    Color bgColor,
    Color iconColor,
    IconData icon,
  ) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            count,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  // Cadre de domaine ajusté (Taille fixe et propre)
  Widget _buildDomainCard(
    String title,
    IconData icon,
    Color bgColor,
    Color iconColor,
  ) {
    return Container(
      width: 105, // Taille fixe en largeur
      height: 115, // Taille fixe en hauteur
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Espacement propre
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            maxLines: 2, // Empêche le débordement si le texte est long
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Nouveau widget pour les offres récentes
  Widget _buildRecentOfferCard({
    required String title,
    required String company,
    required String location,
    required String type,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          // Logo entreprise
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.business, color: iconColor),
          ),
          const SizedBox(width: 16),
          // Infos offre
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '$company • $location',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDE8DF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    type,
                    style: const TextStyle(
                      color: Color(0xFFE59A73),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Bouton Favoris
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.grey),
            onPressed: () {
              // Lier avec le provider des favoris plus tard
            },
          ),
        ],
      ),
    );
  }
}
