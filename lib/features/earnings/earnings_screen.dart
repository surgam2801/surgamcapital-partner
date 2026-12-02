import 'package:flutter/material.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final amcs = [
      ('HDFC AMC', '₹14,280'),
      ('ICICI Prudential AMC', '₹11,640'),
      ('Nippon India AMC', '₹8,920'),
      ('SBI Funds', '₹7,410'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Earnings'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.download_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Estimated trail this month',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 6),
                  Text(
                    '₹48,250',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                  ),
                  Text('Partner revenue share: 70%'),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Actual paid'),
                      Text(
                        '₹42,180',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  Text('Payout date: 25 March'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Monthly earnings',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Card(
            child: SizedBox(
              height: 150,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [36, 42, 39, 51, 48, 55].map((height) {
                  return Container(
                    width: 28,
                    height: height * 2,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D5C63),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Book health',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text('New SIP clients: 8')),
              Chip(label: Text('SIP stoppage: 2.4%')),
              Chip(label: Text('Largest client AUM: 9.2%')),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Brokerage by AMC',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          ...amcs.map(
            (amc) => Card(
              child: ListTile(
                title: Text(amc.$1),
                trailing: Text(
                  amc.$2,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
