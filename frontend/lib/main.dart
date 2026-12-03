import 'package:flutter/material.dart';
import 'screens/calculator_page.dart';
void main() => runApp(const CalculatorApp());
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Calculatrice SOA', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8064C8), brightness: Brightness.dark), useMaterial3: true),
    home: const CalculatorPage());
}
