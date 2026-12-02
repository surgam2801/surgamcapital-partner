import 'package:flutter/material.dart';

import '../../core/widgets.dart';
import '../../data/mock_repository.dart';
import '../../data/models.dart';

class LeadsScreen extends StatefulWidget {
  const LeadsScreen({super.key});

  @override
  State<LeadsScreen> createState() => _LeadsScreenState();
}

class _LeadsScreenState extends State<LeadsScreen> {
  final repository = const MockRepository();
  String filter = 'All';

  @override
  Widget build(BuildContext context) {
    var leads = repository.leads;
    if (filter != 'All') {
      leads = leads.where((lead) => lead.category == filter).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const PageHeader(title: 'Leads'),
        actions: [
          IconButton(
            onPressed: () => _showAddLead(context),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search leads',
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: ['All', 'Hot', 'Warm', 'New'].map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: filter == category,
                    onSelected: (_) => setState(() => filter = category),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: leads.length,
              itemBuilder: (_, index) => _LeadCard(lead: leads[index]),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddLead(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(context).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Add Lead',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'Name')),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(labelText: 'Mobile number'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 8),
            const TextField(decoration: InputDecoration(labelText: 'City')),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Save lead'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeadCard extends StatelessWidget {
  const _LeadCard({required this.lead});

  final Lead lead;

  @override
  Widget build(BuildContext context) {
    final color = lead.category == 'Hot'
        ? const Color(0xFFC73E3E)
        : lead.category == 'Warm'
        ? const Color(0xFFD99000)
        : const Color(0xFF5F9294);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.12),
                  foregroundColor: color,
                  child: Text(lead.name.characters.first),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lead.name,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        '${lead.city} • ${lead.occupation}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text(
                      '${lead.score}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                    const Text('Score', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('Source: ${lead.source}'),
            Text(
              'Last activity: ${lead.lastActivity}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              'Follow-up: ${lead.followUp}',
              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                TextButton(onPressed: () {}, child: const Text('Call')),
                TextButton(onPressed: () {}, child: const Text('WhatsApp')),
                const Spacer(),
                TextButton(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text(lead.name),
                      content: Text(
                        'Lead ID: ${lead.id}\nLatest activity: ${lead.lastActivity}\nFollow-up: ${lead.followUp}',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                  child: const Text('Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
