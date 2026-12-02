import 'package:flutter/material.dart';

import '../../core/widgets.dart';
import '../../data/mock_repository.dart';
import '../../data/models.dart';
import '../onboarding/onboarding_screen.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  final repository = const MockRepository();

  String inr(int amount) =>
      '₹${(amount / 100000).toStringAsFixed(amount >= 100000 ? 1 : 0)} L';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const PageHeader(title: 'Clients')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search investors',
            ),
          ),
          const SizedBox(height: 12),
          ...repository.investors.map(
            (investor) => _InvestorCard(
              investor: investor,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => InvestorDetailScreen(investor: investor),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InvestorCard extends StatelessWidget {
  const _InvestorCard({required this.investor, required this.onTap});

  final Investor investor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(child: Text(investor.name.characters.first)),
        title: Text(
          investor.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${investor.id} • ${investor.status}\nSIP ₹${investor.sipAmount ~/ 1000}K / month',
        ),
        isThreeLine: true,
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '₹${(investor.portfolioValue / 100000).toStringAsFixed(1)} L',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            Text(
              '${investor.xirr}% XIRR',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class InvestorDetailScreen extends StatelessWidget {
  const InvestorDetailScreen({super.key, required this.investor});

  final Investor investor;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: Text(investor.name),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Portfolio'),
              Tab(text: 'Goals'),
              Tab(text: 'SIPs'),
              Tab(text: 'Mandates'),
              Tab(text: 'Reviews'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          investor.id,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '₹${(investor.portfolioValue / 100000).toStringAsFixed(1)} lakh',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text('Portfolio value • ${investor.xirr}% XIRR'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  tileColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  leading: const Icon(Icons.timeline),
                  title: const Text('Onboarding progress'),
                  subtitle: Text(investor.onboardingStage),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                  ),
                ),
              ],
            ),
            const Center(
              child: Text('Asset allocation: 65% equity, 25% debt, 10% hybrid'),
            ),
            const Center(child: Text('Child education goal • 62% funded')),
            Center(child: Text('Monthly SIP: ₹${investor.sipAmount}')),
            const Center(child: Text('UPI AutoPay: Active')),
            const Center(
              child: Text('Last review: 15 Mar 2026\nNext review: 15 Jun 2026'),
            ),
          ],
        ),
      ),
    );
  }
}
