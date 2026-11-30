import 'package:flutter/material.dart';

import 'pricing_screen.dart';
import 'kpi_screen.dart';
import 'sales_target_screen.dart';
import 'sales_planner_screen.dart';
import 'performance_screen.dart';

class RetailTool {
  final String title, subtitle;
  final IconData icon;
  final Color color;
  final Widget page;
  RetailTool(this.title, this.subtitle, this.icon, this.color, this.page);
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final tools = <RetailTool>[
      RetailTool(
        'Pricing & Promotions',
        'Discounts and BOGO',
        Icons.local_offer,
        Colors.pinkAccent,
        const PricingScreen(),
      ),
      RetailTool(
        'KPI Dashboard',
        'ATV • UPT • CR • ASP',
        Icons.bar_chart,
        Colors.purpleAccent,
        const KpiScreen(),
      ),
      RetailTool(
        'Sales Target',
        'Track daily achievement',
        Icons.track_changes,
        Colors.cyanAccent,
        const SalesTargetScreen(),
      ),
      RetailTool(
        'Sales Planner',
        'Plan transactions and units',
        Icons.shopping_bag,
        Colors.orangeAccent,
        const SalesPlannerScreen(),
      ),
      RetailTool(
        'Performance',
        'Compare KPIs and get tips',
        Icons.insights,
        Colors.greenAccent,
        const PerformanceScreen(),
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'DEFY',
              style: TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic,
                letterSpacing: -2,
                color: Colors.cyanAccent,
              ),
            ),
            const Text(
              'RETAILWISE',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Your smart retail management assistant'),
            const SizedBox(height: 24),
            for (final t in tools)
              Card(
                color: t.color.withAlpha(35),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: Icon(t.icon, color: t.color, size: 32),
                  title: Text(
                    t.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(t.subtitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => t.page),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            const Text(
              'Retail tip: Recommend complementary products to improve UPT.',
            ),
          ],
        ),
      ),
    );
  }
}
