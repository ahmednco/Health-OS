import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/local_repository.dart';
import 'presentation/providers/app_providers.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final logsBox = await Hive.openBox<dynamic>('daily_logs');
  final settingsBox = await Hive.openBox<dynamic>('settings');
  await NotificationService.instance.init();
  runApp(
    ProviderScope(
      overrides: [
        localRepositoryProvider.overrideWithValue(LocalRepository(logsBox, settingsBox)),
      ],
      child: const TahoorHealthOsApp(),
    ),
  );
}

class TahoorHealthOsApp extends ConsumerWidget {
  const TahoorHealthOsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    return MaterialApp.router(
      title: 'Tahoor Health OS',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: settings.darkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: appRouter,
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: child!,
        breakpoints: const [
          Breakpoint(start: 0, end: 450, name: 'MOBILE'),
          Breakpoint(start: 451, end: 800, name: 'TABLET'),
          Breakpoint(start: 801, end: double.infinity, name: 'DESKTOP'),
        ],
      ),
    );
  }
}
