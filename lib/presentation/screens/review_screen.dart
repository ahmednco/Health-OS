import 'package:flutter/material.dart';

import '../../core/widgets/system_widgets.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const reviewItems = [
      '7-day bodyweight average vs last week',
      'Waist at navel, empty stomach',
      'Squat / Trap-Bar DL / Bench / Row top sets',
      'Nutrition, training, and sleep adherence',
      'Resting HR weekly average',
      'Stress score 1-10',
      'What broke this week?',
      'One change for next week',
      'What should I stop doing next week?',
      'Next week mode: Standard, Founder, or Emergency',
    ];
    final unlocked = DateTime.now().weekday == DateTime.sunday;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Review', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        AppListCard(title: unlocked ? 'Sunday Review Unlocked' : 'Locked until Sunday', subtitle: 'Weekly review is intentionally tight: 15 minutes, one line logged.', icon: unlocked ? Icons.lock_open_outlined : Icons.lock_outline),
        const SectionHeader('Checklist'),
        for (final item in reviewItems) CheckboxListTile(value: false, onChanged: unlocked ? (_) {} : null, title: Text(item)),
        const SectionHeader('Monthly SOP'),
        const AppListCard(title: 'Weeks 4, 8, 12, 16', subtitle: 'Photos, measurements, compound audit, movement quality, recovery marker, adherence retrospective.', icon: Icons.calendar_view_month_outlined),
      ],
    );
  }
}
