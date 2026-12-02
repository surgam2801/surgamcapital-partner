import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      ('New hot lead', 'Aarav Mehta was marked Hot', '30 min ago', true),
      ('Mandate failed', 'Vikram Kapoor • March SIP', '2 hours ago', true),
      ('KYC update', 'Ananya Sharma completed KYC', 'Yesterday', false),
      (
        'Payout credited',
        '₹42,180 paid for February trail',
        'Yesterday',
        false,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(onPressed: () {}, child: const Text('Mark all read')),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (_, index) {
          final item = notifications[index];
          return Card(
            color: item.$4 ? const Color(0xFFEAF4F3) : Colors.white,
            child: ListTile(
              leading: const Icon(Icons.notifications_outlined),
              title: Text(
                item.$1,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text('${item.$2}\n${item.$3}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
