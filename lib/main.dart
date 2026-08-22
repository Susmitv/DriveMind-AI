  import 'package:flutter/material.dart';
  import 'screens/home_page.dart';

  void main() {
    runApp(const DriveMindApp());
  }

  class DriveMindApp extends StatelessWidget {
    const DriveMindApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const HomePage(),
      );
    }
  }