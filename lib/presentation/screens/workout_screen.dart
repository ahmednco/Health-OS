import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/system_widgets.dart';
import '../../data/seed/seed_data.dart';
import '../../domain/models/app_models.dart';
import '../../utils/program_engine.dart';
import '../providers/app_providers.dart';

class WorkoutScreen extends ConsumerWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final week = ref.read(settingsProvider.notifier).programWeek(DateTime.now());
    final phase = ProgramEngine.phaseForWeek(week);
    final today = ProgramEngine.workoutFor(DateTime.now(), settings.weekMode);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Workout', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        Wrap(spacing: 8, runSpacing: 8, children: [Pill('Week $week'), Pill(phase.name), Pill(settings.weekMode.name)]),
        const SectionHeader('Today'),
        AppListCard(title: today?.name ?? 'No lift scheduled', subtitle: today?.duration ?? 'Use recovery/cardio/mobility rules.', icon: Icons.fitness_center),
        const SectionHeader('Warmup'),
        const AppListCard(title: '10-minute protocol', subtitle: '5 min bike/incline treadmill, 3 min dynamic mobility, activation, then primary ramp sets.', icon: Icons.local_fire_department_outlined),
        const SectionHeader('Sessions'),
        for (final session in SeedData.workouts) _WorkoutSessionCard(session: session),
        const SectionHeader('Progressive Overload'),
        const AppListCard(title: 'Double progression', subtitle: 'Two sessions at top of rep range with target RIR -> add load. Backward two sessions -> deload lift 10%.', icon: Icons.trending_up_outlined),
        const AppListCard(title: 'Load increments', subtitle: 'Lower barbell +2.5 kg, upper barbell +1.25 kg, dumbbells next size, machines +1 pin.', icon: Icons.add_circle_outline),
      ],
    );
  }
}

class _WorkoutSessionCard extends StatelessWidget {
  const _WorkoutSessionCard({required this.session});

  final WorkoutSession session;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        title: Text('${session.name} - ${session.day}', style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text('${session.focus} | ${session.duration}'),
        children: [
          for (final exercise in session.exercises)
            ListTile(
              title: Text(exercise.name),
              subtitle: Text('${exercise.slot} | ${exercise.prescription} | ${exercise.rest}\nSub: ${exercise.substitution ?? exercise.phaseOneSub ?? 'None listed'}'),
              isThreeLine: true,
            ),
        ],
      ),
    );
  }
}

