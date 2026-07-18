import 'package:flutter/material.dart';

import '../../core/widgets/system_widgets.dart';
import '../../data/seed/seed_data.dart';

class HabitsScreen extends StatelessWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = SeedData.habits.map((habit) => habit.group).toSet();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Habits', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        for (final group in groups) ...[
          SectionHeader(group),
          for (final habit in SeedData.habits.where((habit) => habit.group == group))
            CheckboxListTile(
              value: false,
              onChanged: (_) {},
              title: Text(habit.title),
              subtitle: Text(habit.detail),
            ),
        ],
      ],
    );
  }
}
