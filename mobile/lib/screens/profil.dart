import 'package:flutter/material.dart';

class Profil extends StatefulWidget {
  const Profil({super.key});

  @override
  State<Profil> createState() => _Profil();
}

class _Profil extends State<Profil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
  
}

void main() {
  runApp(const PromessesProfilApp());
}

class PromessesProfilApp extends StatelessWidget {
  const PromessesProfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Promesses & Profil',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A47B8)),
        scaffoldBackgroundColor: const Color(0xFFF5F8FC),
      ),
      home: const AppShell(),
    );
  }
}

class PromiseItem {
  final String id;
  final String title;
  final String reference;
  final String verse;
  final String category;
  final String contextText;
  final String conditionsText;
  final String themeText;
  final String? assetImage;

  const PromiseItem({
    required this.id,
    required this.title,
    required this.reference,
    required this.verse,
    required this.category,
    required this.contextText,
    required this.conditionsText,
    required this.themeText,
    this.assetImage,
  });
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _navIndex = 2; // Promesses par défaut comme sur la 1re capture
  final Set<String> _favoriteIds = {};

  static const List<PromiseItem> _promises = [
    PromiseItem(
      id: 'mat-28-20',
      title: 'La présence constante de Dieu',
      reference: 'Matthieu 28:20',
      verse: '« Je suis avec vous tous les jours, jusqu’à la fin du monde. »',
      category: 'Paix',
      contextText:
          'Parole finale de Jésus à ses disciples lors de l’envoi en mission.',
      conditionsText:
          'Marcher dans l’obéissance à sa parole et garder confiance au quotidien.',
      themeText: 'Présence et paix',
    ),
    PromiseItem(
      id: 'phi-4-19',
      title: 'Dieu pourvoira à vos besoins',
      reference: 'Philippiens 4:19',
      verse:
          '« Mon Dieu pourvoira à tous vos besoins, selon sa richesse, avec gloire, en Jésus-Christ. »',
      category: 'Prospérité',
      contextText:
          'Cette promesse est adressée à l’apôtre Paul et à tous les croyants.',
      conditionsText:
          'Faire connaître ses besoins à Dieu avec foi et reconnaissance.',
      themeText: 'Provision et bénédiction',
    ),
  ];

  void _toggleFavorite(String id) {
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
  }

  void _openPromiseDetail(PromiseItem promise) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PromiseDetailScreen(
          promise: promise,
          isFavorite: _favoriteIds.contains(promise.id),
          onToggleFavorite: () => _toggleFavorite(promise.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _PlaceholderPage(title: 'Accueil'),
      const _PlaceholderPage(title: 'Compte rendu'),
      PromisesScreen(
        promises: _promises,
        onOpenDetail: _openPromiseDetail,
      ),
      ProfileScreen(
        userName: 'Victorien Doledji',
        roleLabel: 'Serviteur de Dieu',
        favoriteCount: _favoriteIds.length,
        onOpenFavorites: () {
          setState(() => _navIndex = 2);
        },
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _navIndex, children: pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE3EAF4))),
        ),
        child: NavigationBar(
          height: 68,
          elevation: 0,
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          selectedIndex: _navIndex,
          onDestinationSelected: (i) => setState(() => _navIndex = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: Color(0xFF0B57D0)),
              label: 'Accueil',
            ),
            NavigationDestination(
              icon: Icon(Icons.assignment_outlined),
              selectedIcon: Icon(Icons.assignment, color: Color(0xFF0B57D0)),
              label: 'Compte rendu',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book, color: Color(0xFF0B57D0)),
              label: 'Promesses',
            ),
            NavigationDestination(
              icon: Icon(Icons.more_horiz),
              selectedIcon: Icon(Icons.settings, color: Color(0xFF0B57D0)),
              label: 'Plus',
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PAGE 1 : PROMESSES DE DIEU
// ============================================================================

class PromisesScreen extends StatefulWidget {
  final List<PromiseItem> promises;
  final ValueChanged<PromiseItem> onOpenDetail;

  const PromisesScreen({
    super.key,
    required this.promises,
    required this.onOpenDetail,
  });

  @override
  State<PromisesScreen> createState() => _PromisesScreenState();
}

class _PromisesScreenState extends State<PromisesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedCategory;

  static const List<_CategoryTileData> _categories = [
    _CategoryTileData('Protection', Icons.shield, Color(0xFF168A4A), Color(0xFFDCF3E3)),
    _CategoryTileData('Paix', Icons.flutter_dash, Color(0xFF1D6FE8), Color(0xFFDCE8FC)),
    _CategoryTileData('Prospérité', Icons.monetization_on, Color(0xFFD98A00), Color(0xFFFCF0D4)),
    _CategoryTileData('Guérison', Icons.favorite, Color(0xFFE11D2E), Color(0xFFFCE0DE)),
    _CategoryTileData('Salut', Icons.add, Color(0xFFD98200), Color(0xFFFCF1D6)),
    _CategoryTileData('Direction', Icons.explore, Color(0xFF0E5AE0), Color(0xFFDCE8FC)),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = widget.promises.where((p) {
      final matchesCat =
          _selectedCategory == null || p.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          p.title.toLowerCase().contains(query) ||
          p.verse.toLowerCase().contains(query) ||
          p.reference.toLowerCase().contains(query);
      return matchesCat && matchesQuery;
    }).toList();

    final promiseOfDay = filtered.isNotEmpty
        ? filtered.first
        : widget.promises.first;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF072D7A), Color(0xFF0B49B5), Color(0xFF9FB4E8)],
                stops: [0.0, 0.62, 1.0],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.menu_book, color: Color(0xFFF6C453), size: 24),
                        SizedBox(width: 8),
                        Text(
                          'Promesses de Dieu',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Material(
                      elevation: 3,
                      borderRadius: BorderRadius.circular(26),
                      color: Colors.white,
                      child: TextField(
                        controller: _searchController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Rechercher une promesse...',
                          hintStyle: const TextStyle(color: Color(0xFF64748B)),
                          prefixIcon: const Icon(Icons.search, color: Color(0xFF334155)),
                          suffixIcon: query.isEmpty
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.close),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {});
                                  },
                                ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.96,
                ),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = _selectedCategory == cat.label;
                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      setState(() {
                        _selectedCategory = isSelected ? null : cat.label;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: cat.bgColor,
                        borderRadius: BorderRadius.circular(18),
                        border: isSelected
                            ? Border.all(color: const Color(0xFF0B49B5), width: 2)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(cat.icon, size: 36, color: cat.iconColor),
                          const SizedBox(height: 8),
                          Text(
                            cat.label,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF122340),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),
              const Text(
                'Promesse du jour',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF122340),
                ),
              ),
              const SizedBox(height: 10),
              _PromiseOfDayCard(
                promise: promiseOfDay,
                onReadMore: () => widget.onOpenDetail(promiseOfDay),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _CategoryTileData {
  final String label;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  const _CategoryTileData(this.label, this.icon, this.iconColor, this.bgColor);
}

class _PromiseOfDayCard extends StatelessWidget {
  final PromiseItem promise;
  final VoidCallback onReadMore;

  const _PromiseOfDayCard({
    required this.promise,
    required this.onReadMore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 228,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF3A8DDE),
            Color(0xFF9AC5E8),
            Color(0xFFF3B27A),
            Color(0xFF5D7A2A),
          ],
          stops: [0.0, 0.42, 0.72, 1.0],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                promise.verse,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                  shadows: [Shadow(blurRadius: 8, color: Colors.black38)],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                promise.reference,
                style: const TextStyle(
                  color: Color(0xFF0F2342),
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          ElevatedButton.icon(
            onPressed: onReadMore,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF6C21A),
              foregroundColor: const Color(0xFF14243D),
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            icon: const Text(
              'Lire plus',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            label: const Icon(Icons.arrow_forward, size: 20),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// PAGE 2 : DÉTAIL DE LA PROMESSE
// ============================================================================

class PromiseDetailScreen extends StatelessWidget {
  final PromiseItem promise;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const PromiseDetailScreen({
    super.key,
    required this.promise,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: const Color(0xFF072D7A),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 14),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const Expanded(
                      child: Text(
                        'Détail de la promesse',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              child: Column(
                children: [
                  Container(
                    height: 170,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFFFD88A), Color(0xFF6B5B3E), Color(0xFF283618)],
                      ),
                    ),
                    child: const Icon(
                      Icons.menu_book_rounded,
                      size: 82,
                      color: Color(0xFFFFF3D1),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    promise.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF10213E),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A84FF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      promise.reference,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    promise.verse,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF14243D),
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 18),
                  _DetailInfoCard(
                    icon: Icons.info,
                    iconColor: const Color(0xFF0B3C91),
                    title: 'Contexte',
                    body: promise.contextText,
                  ),
                  const SizedBox(height: 10),
                  _DetailInfoCard(
                    icon: Icons.volunteer_activism,
                    iconColor: const Color(0xFF1D4ED8),
                    title: 'Conditions éventuelles',
                    body: promise.conditionsText,
                  ),
                  const SizedBox(height: 10),
                  _DetailInfoCard(
                    icon: Icons.local_fire_department,
                    iconColor: const Color(0xFFD97706),
                    title: 'Thème',
                    body: promise.themeText,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: onToggleFavorite,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0B49B5),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      icon: Icon(
                        Icons.star,
                        color: isFavorite ? Colors.white : const Color(0xFFF6C21A),
                        size: 26,
                      ),
                      label: Text(
                        isFavorite ? 'Dans les favoris' : 'Ajouter aux favoris',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailInfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;

  const _DetailInfoCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A327A).withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF10213E),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF28374D),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// PAGE 3 : MON PROFIL
// ============================================================================

class ProfileScreen extends StatelessWidget {
  final String userName;
  final String roleLabel;
  final int favoriteCount;
  final VoidCallback onOpenFavorites;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.roleLabel,
    required this.favoriteCount,
    required this.onOpenFavorites,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _ProfileMenuItem(
        icon: Icons.bar_chart_rounded,
        color: const Color(0xFF1D5FD6),
        label: 'Mes statistiques',
        onTap: () {},
      ),
      _ProfileMenuItem(
        icon: Icons.star_rounded,
        color: const Color(0xFFF59E0B),
        label: 'Mes favoris ($favoriteCount)',
        onTap: onOpenFavorites,
      ),
      _ProfileMenuItem(
        icon: Icons.edit_note_rounded,
        color: const Color(0xFF1D5FD6),
        label: 'Mes notes',
        onTap: () {},
      ),
      _ProfileMenuItem(
        icon: Icons.settings,
        color: const Color(0xFF1D5FD6),
        label: 'Paramètres',
        onTap: () {},
      ),
      _ProfileMenuItem(
        icon: Icons.info,
        color: const Color(0xFF1D5FD6),
        label: "À propos de l'application",
        onTap: () {},
      ),
      _ProfileMenuItem(
        icon: Icons.share,
        color: const Color(0xFF1D5FD6),
        label: "Partager l'application",
        onTap: () {},
      ),
    ];

    return Column(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF072D7A),
                Color(0xFF0B49B5),
                Color(0xFFD6E6FA),
                Color(0xFFF5F8FC),
              ],
              stops: [0.0, 0.25, 0.72, 1.0],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const Expanded(
                        child: Text(
                          'Mon Profil',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.settings, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 108,
                    height: 108,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFCFE0F5), Color(0xFF0B3C91)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF072D7A).withValues(alpha: 0.18),
                          blurRadius: 14,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 72,
                      color: Color(0xFF062566),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF10213E),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    roleLabel,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0A327A).withValues(alpha: 0.05),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      for (int i = 0; i < items.length; i++) ...[
                        ListTile(
                          leading: Icon(items[i].icon, color: items[i].color, size: 26),
                          title: Text(
                            items[i].label,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF122340),
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right, color: Color(0xFF334155)),
                          onTap: items[i].onTap,
                        ),
                        if (i < items.length - 1)
                          const Divider(height: 1, indent: 56, color: Color(0xFFE9EFF6)),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE51919),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: const Text(
                      'Se déconnecter',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileMenuItem {
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;
  const _ProfileMenuItem({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Écran $title')),
    );
  }
}