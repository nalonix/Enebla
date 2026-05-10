import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router.dart';
import 'config.dart';

void main() {
  runApp(const ProviderScope(child: EneblaApp()));
}

class EneblaApp extends StatelessWidget {
  const EneblaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, primary: AppColors.primary, background: AppColors.background, surface: AppColors.surface, onSurface: AppColors.text),
        textTheme: const TextTheme(bodyMedium: TextStyle(color: AppColors.text)),
      ),
    );
  }
}
