import 'package:flutter/material.dart';

import '../proposals/proposals_screen.dart';

class FactFindScreen extends StatefulWidget {
  const FactFindScreen({super.key});

  @override
  State<FactFindScreen> createState() => _FactFindScreenState();
}

class _FactFindScreenState extends State<FactFindScreen> {
  int step = 0;
  String selectedRiskAnswer = 'Wait and review after 3 months';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Fact-Find')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LinearProgressIndicator(value: (step + 1) / 3),
          const SizedBox(height: 16),
          if (step == 0) _goalStep(),
          if (step == 1) _horizonStep(),
          if (step == 2) _riskStep(),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (step > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => step--),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: const Text('Back'),
                  ),
                ),
              if (step > 0) const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (step < 2) {
                      setState(() => step++);
                    } else {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const ProposalsScreen(),
                        ),
                      );
                    }
                  },
                  child: Text(step < 2 ? 'Continue' : 'View portfolio'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _goalStep() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Step 1 of 3', style: TextStyle(fontWeight: FontWeight.w700)),
        SizedBox(height: 8),
        Text(
          'Financial goal',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 16),
        TextField(decoration: InputDecoration(labelText: 'Goal name')),
        SizedBox(height: 12),
        TextField(decoration: InputDecoration(labelText: 'Goal category')),
        SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(labelText: 'Target amount'),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(labelText: 'Target year'),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(labelText: 'Current savings'),
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }

  Widget _horizonStep() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Step 2 of 3', style: TextStyle(fontWeight: FontWeight.w700)),
        SizedBox(height: 8),
        Text(
          'Investment capacity',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 16),
        TextField(decoration: InputDecoration(labelText: 'Investment horizon')),
        SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(labelText: 'Monthly investment capacity'),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(
            labelText: 'Lump-sum investment capacity',
          ),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(labelText: 'Existing investments'),
        ),
      ],
    );
  }

  Widget _riskStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Step 3 of 3',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        const Text(
          'Risk comfort',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 16),
        const Text('How would you react if the portfolio fell by 20%?'),
        RadioGroup<String>(
          groupValue: selectedRiskAnswer,
          onChanged: (value) =>
              setState(() => selectedRiskAnswer = value ?? selectedRiskAnswer),
          child: Column(
            children:
                [
                      'Sell investments to prevent more loss',
                      'Wait and review after 3 months',
                      'Invest more during the fall',
                    ]
                    .map(
                      (answer) => RadioListTile<String>(
                        title: Text(answer),
                        value: answer,
                      ),
                    )
                    .toList(),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          color: const Color(0xFFE8F3F2),
          child: const ListTile(
            leading: Icon(Icons.insights),
            title: Text('Mock risk profile'),
            subtitle: Text('Moderate'),
          ),
        ),
      ],
    );
  }
}
