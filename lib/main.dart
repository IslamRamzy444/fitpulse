import 'package:fitpulse/core/routes/app_routes.dart';
import 'package:fitpulse/core/routes/route_generator.dart';
import 'package:fitpulse/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: RouteGenerator.getRoutes,
      initialRoute: AppRoutes.home,
      theme:AppTheme.lightTheme,
      themeMode: ThemeMode.light
    );
  }
}
