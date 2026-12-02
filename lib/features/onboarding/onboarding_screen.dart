import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stages = [
      ('Proposal Accepted', 'Completed', Icons.check_circle),
      ('KYC Verification', 'Completed', Icons.check_circle),
      ('Nominee and FATCA', 'Pending investor action', Icons.pending_actions),
      ('Client Code (UCC)', 'Not started', Icons.radio_button_unchecked),
      ('UPI AutoPay Mandate', 'Not started', Icons.radio_button_unchecked),
      ('First SIP Registration', 'Not started', Icons.radio_button_unchecked),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Onboarding journey')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.person)),
              title: Text('Ananya Sharma'),
              subtitle: Text('INV-2041 • Nominee and FATCA'),
              trailing: Text('In progress'),
            ),
          ),
          const SizedBox(height: 8),
          ...stages.map(
            (stage) => Card(
              child: ListTile(
                leading: Icon(
                  stage.$3,
                  color: stage.$2 == 'Completed' ? Colors.green : Colors.amber,
                ),
                title: Text(stage.$1),
                subtitle: Text(stage.$2),
                trailing: stage.$2 == 'Pending investor action'
                    ? TextButton(onPressed: () {}, child: const Text('Resend'))
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
