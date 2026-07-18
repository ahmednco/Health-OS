import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets/system_widgets.dart';
import '../../utils/program_engine.dart';
import '../providers/app_providers.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logs = ref.watch(allLogsProvider);
    final spots = <FlSpot>[
      for (var i = 0; i < logs.length; i++) FlSpot(i.toDouble(), ProgramEngine.recoveryScore(logs[i]).toDouble()),
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Progress', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 4 : 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.35,
          children: [
            MetricTile(label: 'Logged Days', value: '${logs.length}', icon: Icons.event_available_outlined),
            MetricTile(label: 'Training Days', value: '${logs.where((log) => log.trained).length}', icon: Icons.fitness_center_outlined),
            MetricTile(label: 'Protein Days', value: '${logs.where((log) => log.proteinDone).length}', icon: Icons.egg_alt_outlined),
            MetricTile(label: 'Avg Recovery', value: logs.isEmpty ? '--' : '${(logs.map(ProgramEngine.recoveryScore).reduce((a, b) => a + b) / logs.length).round()}%', icon: Icons.monitor_heart_outlined),
          ],
        ),
        const SectionHeader('Recovery Trend'),
        SizedBox(
          height: 220,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: spots.length < 2
                  ? const Center(child: Text('Log at least two days to draw charts.'))
                  : LineChart(
                      LineChartData(
                        minY: 0,
                        maxY: 100,
                        gridData: const FlGridData(show: true),
                        titlesData: const FlTitlesData(leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 36)), bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)), topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)), rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false))),
                        lineBarsData: [LineChartBarData(spots: spots, isCurved: true, barWidth: 3, dotData: const FlDotData(show: false))],
                      ),
                    ),
            ),
          ),
        ),
        const SectionHeader('Tracked KPIs'),
        const AppListCard(title: 'Weekly', subtitle: 'Bodyweight trend, waist, strength, sleep, stress, recovery, adherence.', icon: Icons.analytics_outlined),
        const AppListCard(title: 'Monthly', subtitle: 'Photos, chest, waist, hips, thigh, arm, compound audit, movement quality, blood work at Wk 8 and Wk 16.', icon: Icons.photo_camera_outlined),
      ],
    );
  }
}
