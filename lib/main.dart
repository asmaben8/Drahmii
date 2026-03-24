import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const ExpensePrototypeApp());
}

class ExpensePrototypeApp extends StatelessWidget {
  const ExpensePrototypeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion Budget',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(onNavigateToCategories: () {
        setState(() => _selectedIndex = 1);
      }),
      const CategoriesScreen(),
      const _PlaceholderScreen(title: 'Portefeuille'),
      const _PlaceholderScreen(title: 'Calendrier'),
      const _PlaceholderScreen(title: 'Profil'),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onNavigateToCategories});

  final VoidCallback onNavigateToCategories;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _ScreenHeader(
              leadingIcon: Icons.dashboard_customize_rounded,
              title: 'Tableau De Bord',
            ),
            const SizedBox(height: 28),
            const Text(
              'Bonjour ASMA',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 16),
            const _DashboardSummaryCard(),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.pie_chart_rounded,
                  color: AppColors.primaryDark.withValues(alpha: 0.9),
                  size: 28,
                ),
                const SizedBox(width: 10),
                const Text(
                  'Répartition des dépenses :',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _ChartCard(onNavigateToCategories: onNavigateToCategories),
            const SizedBox(height: 18),
            Row(
              children: [
                Icon(
                  Icons.gps_fixed_rounded,
                  color: AppColors.successDark,
                  size: 30,
                ),
                const SizedBox(width: 12),
                const Text(
                  'Objectif',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: _ScreenHeader(
              leadingIcon: Icons.menu_rounded,
              title: 'Catégories',
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
              children: [
                const _CategoriesSummaryCard(),
                const SizedBox(height: 20),
                SizedBox(
                  height: 44,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF4A67C2),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      '+ Ajouter une catégorie',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ...appCategories.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _CategoryCard(category: category),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScreenHeader extends StatelessWidget {
  const _ScreenHeader({required this.leadingIcon, required this.title});

  final IconData leadingIcon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(leadingIcon, color: AppColors.primaryDark),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark,
            ),
          ),
        ),
        const _TopActionButton(icon: Icons.settings_rounded),
        const SizedBox(width: 8),
        const _TopActionButton(icon: Icons.dark_mode_rounded),
      ],
    );
  }
}

class _DashboardSummaryCard extends StatelessWidget {
  const _DashboardSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF7780F7),
            Color(0xFFB6B8EB),
            Color(0xFFF8F7FA),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.calendar_month_rounded, size: 20, color: Color(0xFF5E5A66)),
              SizedBox(width: 8),
              Text(
                '08/03/2026',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1F1F1F),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(
                child: _SummaryLine(
                  icon: Icons.account_balance_wallet_rounded,
                  label: 'Sold Restant :',
                  amount: '+25000 DA',
                  amountColor: AppColors.successDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const _SummaryLine(
            icon: Icons.payments_rounded,
            label: 'Montant dépensé :',
            amount: '-25000 DA',
            amountColor: AppColors.danger,
          ),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.icon,
    required this.label,
    required this.amount,
    required this.amountColor,
  });

  final IconData icon;
  final String label;
  final String amount;
  final Color amountColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: amountColor, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: amountColor,
          ),
        ),
      ],
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.onNavigateToCategories});

  final VoidCallback onNavigateToCategories;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primaryDark.withValues(alpha: 0.2)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 246,
                  height: 246,
                  child: CustomPaint(
                    painter: ExpensePieChartPainter(
                      sections: [
                        for (final category in appCategories)
                          PieSection(color: category.color, value: category.percentage.toDouble()),
                      ],
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      '06',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w700,
                        color: AppColors.danger,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'categories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.danger,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    _LegendItem(category: appCategories[0]),
                    const SizedBox(height: 14),
                    _LegendItem(category: appCategories[1]),
                    const SizedBox(height: 14),
                    _LegendItem(category: appCategories[4]),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  children: [
                    _LegendItem(category: appCategories[3]),
                    const SizedBox(height: 14),
                    _LegendItem(category: appCategories[2]),
                    const SizedBox(height: 14),
                    _LegendItem(category: appCategories[5]),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onNavigateToCategories,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Voir les catégories'),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.category});

  final CategoryData category;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: category.color.withValues(alpha: 0.16),
            shape: BoxShape.circle,
          ),
          child: Icon(category.icon, size: 12, color: category.color),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '${category.title} ${category.percentage}%',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: category.color,
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoriesSummaryCard extends StatelessWidget {
  const _CategoriesSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF7780F7),
            Color(0xFFB6B8EB),
            Color(0xFFF8F7FA),
          ],
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.65),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.payments_outlined,
              color: Color(0xFF4C4C4C),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'Total dépense :',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF434343),
              ),
            ),
          ),
          const Text(
            '-25000 DA',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.danger,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category});

  final CategoryData category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withValues(alpha: 0.12)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: category.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(category.icon, color: category.color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: category.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${category.operations} opérations',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          Text(
            category.amount,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 10),
          const _CardAction(icon: Icons.remove_circle_outline_rounded),
          const SizedBox(width: 4),
          const _CardAction(icon: Icons.qr_code_scanner_rounded),
          const SizedBox(width: 4),
          const _CardAction(icon: Icons.delete_outline_rounded),
        ],
      ),
    );
  }
}

class _CardAction extends StatelessWidget {
  const _CardAction({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      visualDensity: VisualDensity.compact,
      onPressed: () {},
      icon: Icon(icon, size: 22, color: Colors.black87),
    );
  }
}

class _TopActionButton extends StatelessWidget {
  const _TopActionButton({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: AppColors.primaryDark.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 18, color: AppColors.primaryDark),
    );
  }
}

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.home_rounded, 0),
      (Icons.payments_rounded, 1),
      (Icons.account_balance_wallet_rounded, 2),
      (Icons.calendar_month_rounded, 3),
      (Icons.person_rounded, 4),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFAEB6F4).withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final item in items)
              _NavItem(
                icon: item.$1,
                active: currentIndex == item.$2,
                onTap: () => onTap(item.$2),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : const Color(0xFFE3E3E3),
          shape: BoxShape.circle,
          boxShadow: active
              ? const [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          color: active ? const Color(0xFFF0F0F8) : Colors.black87,
          size: 24,
        ),
      ),
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryDark,
          ),
        ),
      ),
    );
  }
}

class ExpensePieChartPainter extends CustomPainter {
  ExpensePieChartPainter({required this.sections});

  final List<PieSection> sections;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = math.min(size.width, size.height) / 2;
    final innerRadius = radius * 0.56;
    var startAngle = -math.pi / 2;
    final total = sections.fold<double>(0, (sum, item) => sum + item.value);

    for (final section in sections) {
      final sweepAngle = (section.value / total) * math.pi * 2;
      final paint = Paint()
        ..color = section.color
        ..style = PaintingStyle.fill;

      final path = Path()
        ..moveTo(center.dx, center.dy)
        ..arcTo(Rect.fromCircle(center: center, radius: radius), startAngle, sweepAngle, false)
        ..close();

      canvas.drawPath(path, paint);
      startAngle += sweepAngle;
    }

    canvas.drawCircle(center, innerRadius, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant ExpensePieChartPainter oldDelegate) {
    return oldDelegate.sections != sections;
  }
}

class PieSection {
  const PieSection({required this.color, required this.value});

  final Color color;
  final double value;
}

class CategoryData {
  const CategoryData({
    required this.title,
    required this.operations,
    required this.amount,
    required this.percentage,
    required this.color,
    required this.icon,
  });

  final String title;
  final int operations;
  final String amount;
  final int percentage;
  final Color color;
  final IconData icon;
}

class AppColors {
  static const Color primary = Color(0xFF6A63D6);
  static const Color primaryDark = Color(0xFF37214E);
  static const Color danger = Color(0xFFD13B3B);
  static const Color successDark = Color(0xFF205E22);
}

const List<CategoryData> appCategories = [
  CategoryData(
    title: 'Alimentation',
    operations: 5,
    amount: '7500 DA',
    percentage: 30,
    color: Color(0xFFFF9000),
    icon: Icons.fastfood_rounded,
  ),
  CategoryData(
    title: 'Transport',
    operations: 2,
    amount: '6000 DA',
    percentage: 24,
    color: Color(0xFFD13B3B),
    icon: Icons.directions_bus_rounded,
  ),
  CategoryData(
    title: 'Shopping',
    operations: 4,
    amount: '5000 DA',
    percentage: 20,
    color: Color(0xFF6C4497),
    icon: Icons.shopping_bag_rounded,
  ),
  CategoryData(
    title: 'Sport',
    operations: 1,
    amount: '2000 DA',
    percentage: 8,
    color: Color(0xFF24355F),
    icon: Icons.fitness_center_rounded,
  ),
  CategoryData(
    title: 'Etudes',
    operations: 3,
    amount: '3000 DA',
    percentage: 12,
    color: Color(0xFFBB3D3D),
    icon: Icons.menu_book_rounded,
  ),
  CategoryData(
    title: 'Loisirs',
    operations: 2,
    amount: '1500 DA',
    percentage: 6,
    color: Color(0xFFD88818),
    icon: Icons.sports_esports_rounded,
  ),
];
