import 'package:flutter/material.dart';

class Actes extends StatefulWidget {
  const Actes({super.key});

  @override
  State<Actes> createState() => _Actes();
}

class _Actes extends State<Actes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
  
}


void main() {
  runApp(const CompteRenduMensuelApp());
}

class CompteRenduMensuelApp extends StatelessWidget {
  const CompteRenduMensuelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Compte Rendu Mensuel',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0A47B8)),
        scaffoldBackgroundColor: const Color(0xFFF6F9FC),
      ),
      home: const CompteRenduMensuelScreen(),
    );
  }
}

class _ActivityRow {
  final String label;
  final String total;
  final IconData icon;
  final Color iconColor;
  final double indent;
  final bool isSectionHeader;
  final bool isTotalBold;
  final Color? totalColor;

  const _ActivityRow({
    required this.label,
    required this.total,
    required this.icon,
    required this.iconColor,
    this.indent = 0,
    this.isSectionHeader = false,
    this.isTotalBold = true,
    this.totalColor,
  });
}

class CompteRenduMensuelScreen extends StatefulWidget {
  const CompteRenduMensuelScreen({super.key});

  @override
  State<CompteRenduMensuelScreen> createState() =>
      _CompteRenduMensuelScreenState();
}

class _CompteRenduMensuelScreenState
    extends State<CompteRenduMensuelScreen> {
  int _monthIndex = 1;

  static const List<String> _months = [
    'Mars 2026',
    'Avril 2026',
    'Mai 2026',
    'Juin 2026',
  ];

  static const List<_ActivityRow> _rows = [
    _ActivityRow(
      label: 'Prière (Seul / Partenaire / Conjoint)',
      total: '10h40',
      icon: Icons.volunteer_activism,
      iconColor: Color(0xFF1570EF),
      totalColor: Color(0xFF1D3A8A),
    ),
    _ActivityRow(
      label: 'Méditation',
      total: '14',
      icon: Icons.favorite,
      iconColor: Color(0xFF4F13C9),
      totalColor: Color(0xFF122340),
    ),
    _ActivityRow(
      label: 'Lecture Biblique',
      total: '129',
      icon: Icons.menu_book,
      iconColor: Color(0xFF6D4C41),
      totalColor: Color(0xFF122340),
    ),
    _ActivityRow(
      label: 'Littérature chrétienne',
      total: 'Pensées,\nMariage...',
      icon: Icons.auto_stories,
      iconColor: Color(0xFFD99B00),
      totalColor: Color(0xFF1E3A6E),
    ),
    _ActivityRow(
      label: 'Jeûnes (Complet / Partiel)',
      total: '—',
      icon: Icons.spa,
      iconColor: Color(0xFF8C9A2B),
      totalColor: Color(0xFF5A677D),
    ),
    _ActivityRow(
      label: 'Rencontre (Faiseur / Disciple)',
      total: '1',
      icon: Icons.groups,
      iconColor: Color(0xFF6A1B9A),
      totalColor: Color(0xFF122340),
    ),
    _ActivityRow(
      label: 'Retraite spirituelle',
      total: '—',
      icon: Icons.self_improvement,
      iconColor: Color(0xFF7B1FA2),
      totalColor: Color(0xFF5A677D),
    ),
    _ActivityRow(
      label: 'Dons',
      total: '',
      icon: Icons.card_giftcard,
      iconColor: Color(0xFFE09100),
      isSectionHeader: true,
    ),
    _ActivityRow(
      label: 'Dîmes',
      total: '—',
      icon: Icons.eco,
      iconColor: Color(0xFF168A4A),
      indent: 22,
      totalColor: Color(0xFF5A677D),
    ),
    _ActivityRow(
      label: 'Offrandes',
      total: '',
      icon: Icons.local_florist,
      iconColor: Color(0xFFFFA000),
      indent: 22,
    ),
    _ActivityRow(
      label: 'Autres',
      total: '—',
      icon: Icons.star,
      iconColor: Color(0xFFF57C00),
      indent: 22,
      totalColor: Color(0xFF5A677D),
    ),
    _ActivityRow(
      label: 'Réunions',
      total: '',
      icon: Icons.church,
      iconColor: Color(0xFF1565C0),
      isSectionHeader: true,
    ),
    _ActivityRow(
      label: 'Prière',
      total: '1',
      icon: Icons.front_hand,
      iconColor: Color(0xFF00897B),
      indent: 22,
      totalColor: Color(0xFF122340),
    ),
    _ActivityRow(
      label: 'Adoration',
      total: '1',
      icon: Icons.music_note,
      iconColor: Color(0xFF1E88E5),
      indent: 22,
      totalColor: Color(0xFF122340),
    ),
    _ActivityRow(
      label: 'Enseignement',
      total: '1',
      icon: Icons.school,
      iconColor: Color(0xFF5E35B1),
      indent: 22,
      totalColor: Color(0xFF122340),
    ),
    _ActivityRow(
      label: 'Culte matinale',
      total: '1',
      icon: Icons.wb_sunny,
      iconColor: Color(0xFFFB8C00),
      indent: 22,
      totalColor: Color(0xFF122340),
    ),
    _ActivityRow(
      label: 'Âmes gagnées',
      total: '—',
      icon: Icons.local_fire_department,
      iconColor: Color(0xFFE65100),
      totalColor: Color(0xFF5A677D),
    ),
    _ActivityRow(
      label: 'Visites aux frères',
      total: '—',
      icon: Icons.diversity_1,
      iconColor: Color(0xFF1976D2),
      totalColor: Color(0xFF5A677D),
    ),
  ];

  void _previousMonth() {
    setState(() {
      _monthIndex = (_monthIndex - 1 + _months.length) % _months.length;
    });
  }

  void _nextMonth() {
    setState(() {
      _monthIndex = (_monthIndex + 1) % _months.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(),
          _buildMonthBar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: Column(
                children: [
                  Expanded(child: _buildTableCard()),
                  const SizedBox(height: 10),
                  _buildPrayerNeedsBanner(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF072D7A), Color(0xFF0B49B5)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              const Expanded(
                child: Text(
                  'Compte Rendu Mensuel',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Export / impression du compte rendu...'),
                    ),
                  );
                },
                icon: const Icon(Icons.print_outlined, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMonthBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: _previousMonth,
            icon: const Icon(Icons.chevron_left, size: 28, color: Color(0xFF1E3A6E)),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  size: 22,
                  color: Color(0xFF0B3C91),
                ),
                const SizedBox(width: 10),
                Text(
                  _months[_monthIndex],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF10213E),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _nextMonth,
            icon: const Icon(Icons.chevron_right, size: 28, color: Color(0xFF1E3A6E)),
          ),
        ],
      ),
    );
  }

  Widget _buildTableCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD6E2F0)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: const Color(0xFFEAF1F9),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: const Row(
              children: [
                Expanded(
                  child: Text(
                    'Activités',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F2342),
                    ),
                  ),
                ),
                SizedBox(
                  width: 96,
                  child: Text(
                    'Total',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F2342),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: _rows.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFE2EBF4),
              ),
              itemBuilder: (context, index) {
                final row = _rows[index];
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            10 + row.indent,
                            8,
                            8,
                            8,
                          ),
                          child: Row(
                            children: [
                              Icon(row.icon, size: 18, color: row.iconColor),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  row.label,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: row.isSectionHeader
                                        ? FontWeight.w700
                                        : FontWeight.w600,
                                    color: const Color(0xFF14243D),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: Color(0xFFE2EBF4),
                      ),
                      SizedBox(
                        width: 96,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 6,
                            ),
                            child: Text(
                              row.total,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: row.total.contains('\n') ? 12 : 14,
                                fontWeight: row.isTotalBold
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: row.totalColor ?? const Color(0xFF14243D),
                                height: 1.15,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerNeedsBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFCDE5FA),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Column(
        children: [
          Text(
            'Besoins de prière :',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF10213E),
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Salaires réguliers, salaire en fonction du poste.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E3354),
            ),
          ),
        ],
      ),
    );
  }
}