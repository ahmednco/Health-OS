import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../core/widgets/system_widgets.dart';
import '../../utils/program_engine.dart';
import '../providers/app_providers.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedDateProvider);
    final settings = ref.watch(settingsProvider);
    final workout = ProgramEngine.workoutFor(selected, settings.weekMode);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Calendar', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        Card(
          child: TableCalendar<String>(
            firstDay: DateTime.now().subtract(const Duration(days: 365)),
            lastDay: DateTime.now().add(const Duration(days: 365)),
            focusedDay: selected,
            selectedDayPredicate: (day) => isSameDay(day, selected),
            onDaySelected: (day, focusedDay) => ref.read(selectedDateProvider.notifier).state = day,
            eventLoader: (day) {
              final item = ProgramEngine.workoutFor(day, settings.weekMode);
              return item == null ? const [] : [item.name];
            },
            calendarStyle: CalendarStyle(markerDecoration: BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle)),
          ),
        ),
        const SectionHeader('Selected Day'),
        AppListCard(title: workout?.name ?? 'No workout scheduled', subtitle: workout?.focus ?? 'Use recovery, meal prep, review, or rest tasks.', icon: Icons.event_note_outlined),
        const AppListCard(title: 'Calendar anchors', subtitle: 'Program weeks, workout days, meal prep, review, photos, deload, blood tests, supplements.', icon: Icons.calendar_month_outlined),
      ],
    );
  }
}
