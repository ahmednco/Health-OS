import 'package:flutter/material.dart';

import '../../core/widgets/system_widgets.dart';

class RecoveryScreen extends StatelessWidget {
  const RecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const modules = [
      ('Sleep Protocol', 'Fixed sleep/wake schedule, sleep environment, pre-bed nutrition, sleep debt tracking.'),
      ('Morning Routine', 'Hydration, sunlight, mobility activation, breathing, supplements, readiness check.'),
      ('Night Routine', 'Digital sunset, wind-down protocol, stretching, breathing, journaling, sleep preparation timeline.'),
      ('Recovery Days', 'Zone 2 cardio, mobility, walking, fatigue management, deload integration.'),
      ('Stretching Protocol', 'Dynamic warmup, post-workout stretches, daily routine, weekly mobility progression.'),
      ('Foam Rolling', 'Muscle-by-muscle protocol, duration, before/after usage, contraindications.'),
      ('Stress Management', 'Cognitive recovery, workload management, readiness indicators, decompression.'),
      ('Cold Exposure', 'Timing, temperature, duration, frequency, contraindications, when to avoid.'),
      ('Sauna Protocol', 'Frequency, duration, temperature range, hydration, contraindications.'),
      ('Meditation', 'Daily breathwork, focus training, stress reduction, sleep-focused meditation.'),
      ('Walking', 'Step targets, post-meal walks, recovery walks, Zone 1 walking, fat-loss integration.'),
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Recovery', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const AppListCard(title: 'Prime directive', subtitle: 'Sleep precedes optimization of training or supplements. Recovery days are active, not inactive.', icon: Icons.bedtime_outlined),
        const SectionHeader('Modules'),
        for (final item in modules) AppListCard(title: item.$1, subtitle: item.$2, icon: Icons.spa_outlined),
        const SectionHeader('Bottlenecks'),
        const AppListCard(title: 'Primary recovery leaks', subtitle: 'Chronic sleep debt, prolonged sitting, high cognitive workload, and stress.', icon: Icons.warning_amber_outlined),
      ],
    );
  }
}
