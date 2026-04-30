import 'package:flutter/material.dart';

import 'features/user_dashboard/presentation/pages/dashboard.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Demo App',

      theme: ThemeData (
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6750A4),
        fontFamily: 'Inter',

        scaffoldBackgroundColor: Colors.white,
      ),

      home: const DashboardScreen(),
    );
  }
}