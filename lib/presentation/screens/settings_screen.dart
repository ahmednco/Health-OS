import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/system_widgets.dart';
import '../../domain/models/app_models.dart';
import '../providers/app_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final repo = ref.watch(localRepositoryProvider);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Settings', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SectionHeader('Program'),
        AppListCard(title: 'Start date', subtitle: settings.programStartIso, icon: Icons.play_arrow_outlined),
        SegmentedButton<WeekMode>(
          segments: const [
            ButtonSegment(value: WeekMode.standard4, label: Text('4 Day')),
            ButtonSegment(value: WeekMode.crunch3, label: Text('3 Day')),
            ButtonSegment(value: WeekMode.abort2, label: Text('2 Day')),
            ButtonSegment(value: WeekMode.emergency, label: Text('Emergency')),
          ],
          selected: {settings.weekMode},
          onSelectionChanged: (selection) {
            ref.read(settingsProvider.notifier).update(AppSettings(
                  programStartIso: settings.programStartIso,
                  programLengthWeeks: settings.programLengthWeeks,
                  weekMode: selection.first,
                  darkMode: settings.darkMode,
                  units: settings.units,
                ));
          },
        ),
        SwitchListTile(
          value: settings.darkMode,
          onChanged: (value) => ref.read(settingsProvider.notifier).update(AppSettings(
                programStartIso: settings.programStartIso,
                programLengthWeeks: settings.programLengthWeeks,
                weekMode: settings.weekMode,
                darkMode: value,
                units: settings.units,
              )),
          title: const Text('Dark mode'),
        ),
        const SectionHeader('Targets'),
        const AppListCard(title: 'Macros', subtitle: '2050 kcal, 160g protein, 190-210g carbs, 60-65g fat, 30-35g fiber.', icon: Icons.pie_chart_outline),
        const AppListCard(title: 'Hydration', subtitle: '3.5-4 L/day with 750 ml during workout.', icon: Icons.water_drop_outlined),
        const SectionHeader('Backup'),
        FilledButton.icon(
          onPressed: () => _showText(context, 'Export JSON', repo.exportJson()),
          icon: const Icon(Icons.upload_file_outlined),
          label: const Text('Export JSON'),
        ),
        OutlinedButton.icon(
          onPressed: () => _showImport(context, ref),
          icon: const Icon(Icons.download_outlined),
          label: const Text('Import JSON'),
        ),
        TextButton.icon(
          onPressed: () async {
            await repo.resetProgram();
            if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Program data reset.')));
          },
          icon: const Icon(Icons.restart_alt_outlined),
          label: const Text('Reset Program'),
        ),
      ],
    );
  }

  void _showText(BuildContext context, String title, String text) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: SelectableText(text)),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
      ),
    );
  }

  void _showImport(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Import JSON'),
        content: TextField(controller: controller, minLines: 6, maxLines: 10),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              await ref.read(localRepositoryProvider).importJson(controller.text);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Import'),
          ),
        ],
      ),
    );
  }
}
