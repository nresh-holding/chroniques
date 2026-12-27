import 'dart:math' as math;

import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _Dashboard();
}

class _Dashboard extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/chronique.png',
              width: 40,
              height: 40,
            ),

            const SizedBox(width: 10),

            Text(
              'Dashboard',
              style: TextStyle(
                fontWeight: FontWeight.bold
              ),
            ),
          ],
        ),
        actions: [
          Icon(Icons.calendar_month),
          SizedBox(width: 10,)
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Column(
          children: [
            _buildUserHeader(),
            const SizedBox(height: 10),
            _buildStat()
          ],
        ),
      ),
    );
  }

  Widget _buildUserHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 34,
          backgroundColor: Colors.white.withValues(alpha: 0.92),
          child: const Icon(
            Icons.person,
            size: 44,
            color: Color(0xFF0B4DB8),
          ),
        ),
        SizedBox(width: 16,),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Salut Victorien !',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'Sois beni !!!',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          )
        )
      ],
    );
  }

  Widget _buildStat() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          _buildMonthSelector(),
          SizedBox(height: 16,),
          _buildStatsGrid(),
          SizedBox(height: 16,),
          _buildOverviewSection(),
          SizedBox(height: 16,),
          _buildVerseCard(),
          SizedBox(height: 16,),
          _buildMetricsGrid(),
          SizedBox(height: 16,),
          _buildEvolutionSection(),
          SizedBox(height: 16,),

        ],
      ),
    );
  }

  Widget _buildMonthSelector() {

    String selectedMonth = 'Avril 2026';
    final List<String> months = const [
      'Mars 2026',
      'Avril 2026',
      'Mai 2026',
      'Juin 2026',
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A327A).withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedMonth,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1A2B4C)),
          items: months
              .map(
                (month) => DropdownMenuItem(
                  value: month,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_rounded,
                        size: 20,
                        color: Color(0xFF1D5FD6),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Mois : $month',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF122340),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) setState(() => selectedMonth = value);
          },
        ),
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 1.25,
      children: const [
        _StatCard(
          backgroundColor: Color(0xFFDCEBFC),
          icon: Icons.front_hand_outlined,
          iconColor: Color(0xFF1570EF),
          title: 'Prière',
          value: '10h40',
        ),
        _StatCard(
          backgroundColor: Color(0xFFDDF4E5),
          icon: Icons.menu_book,
          iconColor: Color(0xFF168A4A),
          title: 'Lecture biblique',
          value: '129',
        ),
        _StatCard(
          backgroundColor: Color(0xFFF1E3FC),
          icon: Icons.favorite,
          iconColor: Color(0xFF4F13C9),
          title: 'Méditation',
          value: '14',
        ),
        _StatCard(
          backgroundColor: Color(0xFFFFF0D4),
          icon: Icons.card_giftcard,
          iconColor: Color(0xFFC68400),
          title: 'Dons',
          value: '107.400 XOF',
          subtitle: '(avec Gal 6:6)',
          subtitleColor: Color(0xFFC68400),
        ),
      ],
    );
  }

  Widget _buildOverviewSection() {
    const segments = [
      _DonutSegment(value: 0.32, color: Color(0xFF1677FF)),
      _DonutSegment(value: 0.38, color: Color(0xFF28965A)),
      _DonutSegment(value: 0.22, color: Color(0xFFFF9500)),
      _DonutSegment(value: 0.08, color: Color(0xFFB388EB)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.bar_chart_rounded, color: Color(0xFF1D5FD6), size: 22),
            SizedBox(width: 8),
            Text(
              "Vue d'ensemble",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF122340),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            SizedBox(
              width: 132,
              height: 132,
              child: CustomPaint(
                painter: _DonutChartPainter(segments: segments),
              ),
            ),
            const SizedBox(width: 24),
            const Expanded(
              child: Column(
                children: [
                  _LegendRow(color: Color(0xFF1677FF), label: 'Prière', percent: '32%'),
                  SizedBox(height: 12),
                  _LegendRow(color: Color(0xFF28965A), label: 'Lecture', percent: '38%'),
                  SizedBox(height: 12),
                  _LegendRow(color: Color(0xFFFF9500), label: 'Dons', percent: '30%'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVerseCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFCDE5FA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Text(
            "« Que celui à qui l'on enseigne la parole fasse part de tous ses biens à celui qui l'enseigne. »",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.5,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w600,
              color: Color(0xFF122340),
              height: 1.35,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Galates 6:6',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Color(0xFFB57B00),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 1.02,
      children: const [
        _FinanceCard(
          backgroundColor: Color(0xFFDCF3E4),
          icon: Icons.arrow_upward_rounded,
          iconColor: Color(0xFF0A8F4E),
          title: 'Entrées',
          amount: '750 000',
          currency: 'FCFA',
          amountColor: Color(0xFF0F2B1D),
        ),
        _FinanceCard(
          backgroundColor: Color(0xFFFCE0DE),
          icon: Icons.arrow_downward_rounded,
          iconColor: Color(0xFFE11D1D),
          title: 'Dépenses',
          amount: '420 000',
          currency: 'FCFA',
          amountColor: Color(0xFF331414),
        ),
        _FinanceCard(
          backgroundColor: Color(0xFFDCE8FC),
          icon: Icons.savings_rounded,
          iconColor: Color(0xFF0E5AE0),
          title: 'Épargne',
          amount: '100 000',
          currency: 'FCFA',
          amountColor: Color(0xFF0C224A),
        ),
        _FinanceCard(
          backgroundColor: Color(0xFFFCECC8),
          icon: Icons.account_balance_wallet_rounded,
          iconColor: Color(0xFFF09800),
          title: 'Solde',
          amount: '230 000',
          currency: 'FCFA',
          amountColor: Color(0xFF4A2E00),
        ),
      ],
    );
  }

  Widget _buildEvolutionSection() {
    const List<_WeeklyFinanceData> weeklyData = [
    _WeeklyFinanceData(label: 'S1', entries: 680000, expenses: 395000, savings: 400000),
    _WeeklyFinanceData(label: 'S2', entries: 540000, expenses: 355000, savings: 395000),
    _WeeklyFinanceData(label: 'S3', entries: 650000, expenses: 365000, savings: 345000),
    _WeeklyFinanceData(label: 'S4', entries: 615000, expenses: 345000, savings: 365000),
  ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Évolution financière',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: Color(0xFF10213E),
          ),
        ),
        const SizedBox(height: 12),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LegendDot(color: Color(0xFF089B5B), label: 'Entrées'),
            SizedBox(width: 18),
            _LegendDot(color: Color(0xFFEF2323), label: 'Dépenses'),
            SizedBox(width: 18),
            _LegendDot(color: Color(0xFF0B57E8), label: 'Épargne'),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 220,
          padding: const EdgeInsets.fromLTRB(4, 8, 8, 4),
          child: CustomPaint(
            painter: _GroupedBarChartPainter(
              data: weeklyData,
              maxValue: 800000,
            ),
          ),
        ),
      ],
    );
  }

}

class _StatCard extends StatelessWidget {
  final Color backgroundColor;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? value;
  final String? subtitle;
  final Color? subtitleColor;

  const _StatCard({
    required this.backgroundColor,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.value,
    this.subtitle,
    this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 34, color: iconColor),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF122340),
            ),
          ),
          if (value != null) ...[
            const SizedBox(height: 4),
            Text(
              value!,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0E1B33),
              ),
            ),
          ],
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: subtitleColor ?? const Color(0xFF122340),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String label;
  final String percent;

  const _LegendRow({
    required this.color,
    required this.label,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E2D4A),
            ),
          ),
        ),
        Text(
          percent,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF122340),
          ),
        ),
      ],
    );
  }
}

class _DonutSegment {
  final double value;
  final Color color;
  const _DonutSegment({required this.value, required this.color});
}

class _DonutChartPainter extends CustomPainter {
  final List<_DonutSegment> segments;
  const _DonutChartPainter({required this.segments});

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 24.0;
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    double startAngle = -math.pi / 2;
    for (final segment in segments) {
      final sweepAngle = segment.value * 2 * math.pi;
      final paint = Paint()
        ..color = segment.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) =>
      oldDelegate.segments != segments;
}

class _PlaceholderTab extends StatelessWidget {
  final String title;
  const _PlaceholderTab({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Écran $title')),
    );
  }
}

class _FinanceCard extends StatelessWidget {
  final Color backgroundColor;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String amount;
  final String currency;
  final Color amountColor;

  const _FinanceCard({
    required this.backgroundColor,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.amount,
    required this.currency,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 38, color: iconColor),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF13223A),
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              amount,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: amountColor,
                letterSpacing: -0.4,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            currency,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF28374D),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF16243D),
          ),
        ),
      ],
    );
  }
}

class _WeeklyFinanceData {
  final String label;
  final double entries;
  final double expenses;
  final double savings;

  const _WeeklyFinanceData({
    required this.label,
    required this.entries,
    required this.expenses,
    required this.savings,
  });
}

class _GroupedBarChartPainter extends CustomPainter {
  final List<_WeeklyFinanceData> data;
  final double maxValue;

  const _GroupedBarChartPainter({
    required this.data,
    required this.maxValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const leftAxisWidth = 46.0;
    const bottomAxisHeight = 28.0;
    const topPadding = 8.0;

    final chartLeft = leftAxisWidth;
    final chartTop = topPadding;
    final chartRight = size.width;
    final chartBottom = size.height - bottomAxisHeight;
    final chartHeight = chartBottom - chartTop;
    final chartWidth = chartRight - chartLeft;

    final gridPaint = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1;

    const tickLabels = ['800k', '600k', '400k', '200k', '0'];
    for (int i = 0; i < tickLabels.length; i++) {
      final ratio = i / (tickLabels.length - 1);
      final y = chartTop + ratio * chartHeight;

      canvas.drawLine(Offset(chartLeft, y), Offset(chartRight, y), gridPaint);

      final tp = TextPainter(
        text: TextSpan(
          text: tickLabels[i],
          style: const TextStyle(
            color: Color(0xFF475569),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      tp.paint(canvas, Offset(chartLeft - tp.width - 8, y - tp.height / 2));
    }

    final groupWidth = chartWidth / data.length;
    const barGap = 2.5;

    for (int i = 0; i < data.length; i++) {
      final item = data[i];
      final groupStart = chartLeft + i * groupWidth;
      final usableWidth = groupWidth * 0.68;
      final barWidth = (usableWidth - barGap * 2) / 3;
      final barsStart = groupStart + (groupWidth - usableWidth) / 2;

      final values = [
        (item.entries, const Color(0xFF089B5B), const Color(0xFF34D399)),
        (item.expenses, const Color(0xFFDC2626), const Color(0xFFF87171)),
        (item.savings, const Color(0xFF0B57E8), const Color(0xFF3B82F6)),
      ];

      for (int b = 0; b < values.length; b++) {
        final (val, baseColor, topColor) = values[b];
        final barHeight = (val / maxValue).clamp(0.0, 1.0) * chartHeight;
        final left = barsStart + b * (barWidth + barGap);
        final top = chartBottom - barHeight;

        final rrect = RRect.fromRectAndCorners(
          Rect.fromLTWH(left, top, barWidth, barHeight),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        );

        final paint = Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [topColor, baseColor],
          ).createShader(rrect.outerRect);

        canvas.drawRRect(rrect, paint);
      }

      final labelPainter = TextPainter(
        text: TextSpan(
          text: item.label,
          style: const TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      labelPainter.paint(
        canvas,
        Offset(
          groupStart + (groupWidth - labelPainter.width) / 2,
          chartBottom + 7,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GroupedBarChartPainter oldDelegate) =>
      oldDelegate.data != data || oldDelegate.maxValue != maxValue;
}