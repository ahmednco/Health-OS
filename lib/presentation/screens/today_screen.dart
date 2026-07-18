import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/widgets/system_widgets.dart';
import '../../data/seed/seed_data.dart';
import '../../domain/models/app_models.dart';
import '../../services/notification_service.dart';
import '../../utils/program_engine.dart';
import '../providers/app_providers.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(selectedDateProvider);
    final settings = ref.watch(settingsProvider);
    final log = ref.watch(dailyLogProvider);
    final week = ref.read(settingsProvider.notifier).programWeek(date);
    final day = ref.read(settingsProvider.notifier).programDay(date);
    final phase = ProgramEngine.phaseForWeek(week);
    final workout = ProgramEngine.workoutFor(date, settings.weekMode);
    final recovery = ProgramEngine.recoveryScore(log);
    final nextMeal = SeedData.meals.firstWhere((meal) => meal.meal == 'Lunch', orElse: () => SeedData.meals.first);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Tahoor Health OS', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        Text(DateFormat.yMMMMEEEEd().format(date)),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 4 : 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.25,
          children: [
            MetricTile(label: 'Program Week', value: '$week', icon: Icons.flag_outlined),
            MetricTile(label: 'Program Day', value: '$day', icon: Icons.calendar_today_outlined),
            MetricTile(label: 'Recovery Score', value: '$recovery%', icon: Icons.monitor_heart_outlined),
            MetricTile(label: 'Countdown', value: '${settings.programLengthWeeks * 7 - day}d', icon: Icons.hourglass_bottom_outlined),
          ],
        ),
        const SectionHeader('Today'),
        AppListCard(title: workout?.name ?? 'No lifting session', subtitle: workout?.focus ?? 'Walk, mobility, review, or rest based on the plan.', icon: Icons.fitness_center_outlined),
        AppListCard(title: 'Next meal: ${nextMeal.meal}', subtitle: '${nextMeal.name} - ${nextMeal.protein}', icon: Icons.restaurant_outlined),
        AppListCard(title: 'Phase: ${phase.name}', subtitle: '${phase.weeks}: ${phase.focus}', icon: Icons.timeline_outlined),
        AppListCard(title: 'Pinned SOP', subtitle: ProgramEngine.readinessDecision(log), icon: Icons.push_pin_outlined),
        const SectionHeader('Remaining Targets'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Pill('Protein: ${log.proteinDone ? 'floor hit' : '160g target'}'),
            Pill('Calories: ${2050 - log.calories} kcal left'),
            Pill('Water: ${4000 - log.waterMl} ml left'),
            Pill('Sleep score: ${log.sleepHours >= 7 ? 'green' : 'protect tonight'}'),
          ],
        ),
        const SectionHeader('Daily Log'),
        _DailyLogForm(log: log),
        FilledButton.icon(
          onPressed: NotificationService.instance.showChecklistReminder,
          icon: const Icon(Icons.notifications_active_outlined),
          label: const Text('Test Offline Reminder'),
        ),
      ],
    );
  }
}

class _DailyLogForm extends ConsumerWidget {
  const _DailyLogForm({required this.log});

  final DailyLog log;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            SwitchListTile(
              value: log.proteinDone,
              onChanged: (value) => ref.read(dailyLogProvider.notifier).save(DailyLog(
                    dateKey: log.dateKey,
                    sleepHours: log.sleepHours,
                    energy: log.energy,
                    mood: log.mood,
                    proteinDone: value,
                    trained: log.trained,
                    waterMl: log.waterMl,
                    calories: log.calories,
                    notes: log.notes,
                  )),
              title: const Text('Protein floor hit'),
            ),
            SwitchListTile(
              value: log.trained,
              onChanged: (value) => ref.read(dailyLogProvider.notifier).save(DailyLog(
                    dateKey: log.dateKey,
                    sleepHours: log.sleepHours,
                    energy: log.energy,
                    mood: log.mood,
                    proteinDone: log.proteinDone,
                    trained: value,
                    waterMl: log.waterMl,
                    calories: log.calories,
                    notes: log.notes,
                  )),
              title: const Text('Training completed'),
            ),
            _SliderRow(label: 'Sleep', value: log.sleepHours, min: 0, max: 10, suffix: 'h', onChanged: (value) => ref.read(dailyLogProvider.notifier).save(DailyLog(dateKey: log.dateKey, sleepHours: value, energy: log.energy, mood: log.mood, proteinDone: log.proteinDone, trained: log.trained, waterMl: log.waterMl, calories: log.calories, notes: log.notes))),
            _SliderRow(label: 'Energy', value: log.energy.toDouble(), min: 1, max: 10, suffix: '/10', onChanged: (value) => ref.read(dailyLogProvider.notifier).save(DailyLog(dateKey: log.dateKey, sleepHours: log.sleepHours, energy: value.round(), mood: log.mood, proteinDone: log.proteinDone, trained: log.trained, waterMl: log.waterMl, calories: log.calories, notes: log.notes))),
          ],
        ),
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({required this.label, required this.value, required this.min, required this.max, required this.suffix, required this.onChanged});

  final String label;
  final double value;
  final double min;
  final double max;
  final String suffix;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 76, child: Text(label)),
        Expanded(child: Slider(value: value.clamp(min, max).toDouble(), min: min, max: max, divisions: (max - min).round(), onChanged: onChanged)),
        SizedBox(width: 54, child: Text('${value.toStringAsFixed(value % 1 == 0 ? 0 : 1)}$suffix')),
      ],
    );
  }
}
