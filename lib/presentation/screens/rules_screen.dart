import 'package:flutter/material.dart';

import '../../core/widgets/system_widgets.dart';
import '../../data/seed/seed_data.dart';

class RulesScreen extends StatefulWidget {
  const RulesScreen({super.key});

  @override
  State<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends State<RulesScreen> {
  String query = '';
  String filter = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ...SeedData.rules.map((rule) => rule.category).toSet()];
    final rules = SeedData.rules.where((rule) {
      final matchesFilter = filter == 'All' || rule.category == filter;
      final text = '${rule.category} ${rule.title} ${rule.body}'.toLowerCase();
      return matchesFilter && text.contains(query.toLowerCase());
    }).toList()
      ..sort((a, b) => a.priority.compareTo(b.priority));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Rules', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        TextField(
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search decision trees, travel, illness, plateau, recovery'),
          onChanged: (value) => setState(() => query = value),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final category in categories)
              ChoiceChip(label: Text(category), selected: filter == category, onSelected: (_) => setState(() => filter = category)),
          ],
        ),
        const SectionHeader('Decision Cards'),
        for (final rule in rules) AppListCard(title: '${rule.category}: ${rule.title}', subtitle: rule.body, icon: rule.priority == 0 ? Icons.priority_high_outlined : Icons.rule_outlined),
      ],
    );
  }
}
