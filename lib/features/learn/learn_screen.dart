import 'package:flutter/material.dart';

import '../../data/mock_repository.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = const MockRepository();
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Learn & Share'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Training'),
              Tab(text: 'Partner Kit'),
              Tab(text: 'Creatives'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: repository.training
                  .map(
                    (item) => Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: item.completed
                              ? const Color(0xFF2E7D32)
                              : const Color(0xFF0D5C63),
                          foregroundColor: Colors.white,
                          child: Icon(
                            item.completed ? Icons.check : Icons.play_arrow,
                          ),
                        ),
                        title: Text(
                          '${item.code} – ${item.title}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text('${item.description}\n${item.duration}'),
                        isThreeLine: true,
                        trailing: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.share),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                Card(
                  child: ListTile(
                    leading: Icon(Icons.record_voice_over),
                    title: Text('Client Pitch'),
                    subtitle: Text('Talk track and value framework'),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.checklist),
                    title: Text('Onboarding Checklist'),
                    subtitle: Text('KYC, FATCA, UCC and mandate steps'),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.health_and_safety),
                    title: Text('Market-Fall Script'),
                    subtitle: Text('Calm, compliant outreach language'),
                  ),
                ),
              ],
            ),
            GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.75,
              children: ['Goals', 'SIP Basics', 'Festive', 'Market Fall'].map((
                category,
              ) {
                return Card(
                  child: InkWell(
                    onTap: () => showDialog<void>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('$category creative'),
                        content: const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Rahul Jain'),
                            Text('ARN-12345'),
                            SizedBox(height: 16),
                            Text(
                              'Mutual fund investments are subject to market risks.',
                            ),
                            SizedBox(height: 8),
                            Chip(label: Text('Compliance: Approved')),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text('Share'),
                          ),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.image_outlined, size: 48),
                          const SizedBox(height: 12),
                          Text(
                            category,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 8),
                          const Text('1:1 preview'),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
