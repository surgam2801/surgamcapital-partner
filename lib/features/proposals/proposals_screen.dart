import 'package:flutter/material.dart';

class ProposalsScreen extends StatelessWidget {
  const ProposalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final portfolios = [
      (
        'Growth',
        '65% Equity • 25% Debt • 10% Hybrid',
        'Aggressive',
        Icons.trending_up,
      ),
      (
        'Retiree',
        '30% Equity • 55% Debt • 15% Hybrid',
        'Conservative',
        Icons.elderly,
      ),
      (
        'Short-term Goal',
        '15% Equity • 75% Debt • 10% Hybrid',
        'Moderate',
        Icons.savings_outlined,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Model portfolios')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Sample portfolios',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const Text(
            'Illustrative only. Scheme selection will follow suitability and compliance checks.',
          ),
          const SizedBox(height: 12),
          ...portfolios.map(
            (portfolio) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(child: Icon(portfolio.$4)),
                title: Text(
                  portfolio.$1,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('${portfolio.$2}\nRisk: ${portfolio.$3}'),
                isThreeLine: true,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showProposal(context, portfolio.$1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showProposal(BuildContext context, String name) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$name proposal',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Monthly SIP'),
              trailing: Text('₹25,000'),
            ),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Illustrative 10-year value'),
              trailing: Text('₹58.2 lakh'),
            ),
            const Text('Allocation'),
            const SizedBox(height: 8),
            const LinearProgressIndicator(value: 0.65),
            const SizedBox(height: 8),
            const Text(
              'Mutual fund investments are subject to market risks. Read all scheme-related documents carefully.',
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Share proposal'),
            ),
          ],
        ),
      ),
    );
  }
}
