import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:munamatch/routes/app_router.dart';
import 'package:munamatch/theme/munamatch_theme.dart';

void main() {
  runApp(const ProviderScope(child: MunamatchApp()));
}

class MunamatchApp extends StatelessWidget {
  const MunamatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Munamatch',
      debugShowCheckedModeBanner: false,
      theme: MunamatchTheme.lightTheme,
      darkTheme: MunamatchTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
