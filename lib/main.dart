import 'package:flutter/material.dart';
import 'package:spendicount/screens/splash_screen.dart';

void main() {
  runApp(const SpendicountApp());
}

class SpendicountApp extends StatelessWidget {
  const SpendicountApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spendicount',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
