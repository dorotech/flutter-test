import 'package:doro_tech/src/config/dependencies.dart';
import 'package:doro_tech/src/routing/router.dart';
import 'package:doro_tech/src/design_system/molecules/themes.dart';
import 'package:doro_tech/src/data/repository/theme/theme_repository.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupInjections();

  final IThemeRepository themeRepository = GetIt.I();

  final savedThemeMode = await themeRepository.getThemeMode();
  savedThemeMode.fold(
    (mode) => themeNotifier.value = mode,
    (error) => themeNotifier.value = ThemeMode.system,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, mode, __) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: mode,
          routerConfig: appRouter,
        );
      },
    );
  }
}
