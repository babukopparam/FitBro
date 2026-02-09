import 'package:flutter/material.dart';

import 'screens/add_visitor_screen.dart';
import 'screens/edit_visitor_screen.dart';
import 'screens/visitor_details_screen.dart';
import 'screens/visitor_list_screen.dart';

void main() {
  runApp(const FitBroApp());
}

class FitBroApp extends StatelessWidget {
  const FitBroApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF16A34A);
    return MaterialApp(
      title: 'FitBro Visitors',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F6F7),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
        ),
      ),
      initialRoute: VisitorListScreen.routeName,
      routes: {
        VisitorListScreen.routeName: (_) => const VisitorListScreen(),
        AddVisitorScreen.routeName: (_) => const AddVisitorScreen(),
        VisitorDetailsScreen.routeName: (_) => const VisitorDetailsScreen(),
        EditVisitorScreen.routeName: (_) => const EditVisitorScreen(),
      },
    );
  }
}
