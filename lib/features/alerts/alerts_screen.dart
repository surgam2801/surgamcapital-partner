import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      (
        'Ananya Sharma',
        'Failed mandate',
        'March SIP could not be debited',
        'Today',
        'High',
      ),
      (
        'Vikram Kapoor',
        'SIP pause',
        'Investor requested a 3-month pause',
        'Yesterday',
        'Medium',
      ),
      (
        'Meera Nair',
        'Frequent check',
        'Portfolio viewed 6 times this week',
        'Today',
        'Medium',
      ),
    ];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Alerts'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'SIP Stoppages'),
              Tab(text: 'Maturities'),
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
                  color: const Color(0xFFFFF3E0),
                  child: const ListTile(
                    leading: Icon(
                      Icons.trending_down,
                      color: Color(0xFFD99000),
                    ),
                    title: Text('Market-Fall Mode'),
                    subtitle: Text(
                      '12 investors at risk • 48-hour outreach deadline',
                    ),
                  ),
                ),
                ...alerts.map(
                  (alert) => Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(alert.$1.characters.first),
                      ),
                      title: Text(
                        alert.$1,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${alert.$2}\n${alert.$3}\n${alert.$4} • ${alert.$5} priority',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.phone),
                      onTap: () {},
                    ),
                  ),
                ),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Market-fall communication script:\n“Short-term volatility is normal. Let us review your goal and the portfolio before making any changes.”',
                    ),
                  ),
                ),
              ],
            ),
            const Center(child: Text('No maturities in the next 30 days')),
            const Center(child: Text('9 quarterly reviews are due this week')),
          ],
        ),
      ),
    );
  }
}
