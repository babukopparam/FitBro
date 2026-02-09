import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const FitBroApp());
}

class FitBroApp extends StatelessWidget {
  const FitBroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitBro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.membershipPlanList,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
