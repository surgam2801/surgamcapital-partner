import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../alerts/alerts_screen.dart';
import '../fact_find/fact_find_screen.dart';
import '../proposals/proposals_screen.dart';
import '../notifications/notifications_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Good morning, Rahul'),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NotificationsScreen()),
            ),
            icon: const Badge(
              label: Text('4'),
              child: Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          const PageHeader(title: 'Business overview'),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.45,
            children: [
              MetricCard(
                label: 'Total AUM',
                value: '₹8.42 Cr',
                icon: Icons.savings_outlined,
              ),
              MetricCard(
                label: 'Monthly SIP book',
                value: '₹6.8 L',
                icon: Icons.repeat,
              ),
              MetricCard(
                label: 'Active SIP clients',
                value: '184',
                icon: Icons.people_alt_outlined,
              ),
              MetricCard(
                label: 'Est. brokerage',
                value: '₹48.2K',
                icon: Icons.currency_rupee,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              title: const Text('Full dashboard'),
              subtitle: const Text('Brokerage by AMC and client'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Needs attention today',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          _AttentionCard(
            icon: Icons.trending_down,
            title: 'SIP-stop risk',
            value: '12 clients',
            detail: 'Market-fall mode • 48-hour outreach',
            color: SurgamTheme.danger,
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const AlertsScreen())),
          ),
          _AttentionCard(
            icon: Icons.link_off,
            title: 'Mandates waiting / failed',
            value: '7 mandates',
            detail: 'Resend UPI AutoPay links',
            color: SurgamTheme.warning,
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const AlertsScreen())),
          ),
          _AttentionCard(
            icon: Icons.event_note,
            title: 'Quarterly reviews',
            value: '5 overdue • 9 due',
            detail: 'Complete reviews with clients',
            color: const Color(0xFF7A5BC8),
            onTap: () {},
          ),
          _AttentionCard(
            icon: Icons.bolt,
            title: 'Hot leads',
            value: '6 waiting',
            detail: 'At least 24 hours old',
            color: SurgamTheme.success,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          const Text(
            'Quick actions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                avatar: const Icon(Icons.description_outlined, size: 18),
                label: const Text('New Fact-Find'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const FactFindScreen()),
                ),
              ),
              ActionChip(
                avatar: const Icon(Icons.share_outlined, size: 18),
                label: const Text('Share training'),
                onPressed: () {},
              ),
              ActionChip(
                avatar: const Icon(Icons.pie_chart_outline, size: 18),
                label: const Text('Model portfolios'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ProposalsScreen()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttentionCard extends StatelessWidget {
  const _AttentionCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.detail,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String value;
  final String detail;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.12),
                foregroundColor: color,
                child: Icon(icon),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                    Text(detail, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
