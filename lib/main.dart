import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() => runApp(const RetailWise());

class RetailWise extends StatelessWidget {
  const RetailWise({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'DEFY RetailWise',
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.teal,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xff111827),
    ),
    home: const HomeScreen(),
  );
}
