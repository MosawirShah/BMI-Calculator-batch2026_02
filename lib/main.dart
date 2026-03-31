import 'package:bmi_calculator_03/input_bmi_screen.dart';
import 'package:bmi_calculator_03/theme_manager.dart';
import 'package:flutter/material.dart';

ThemeManager themeManager = ThemeManager();

void main() {
  runApp(BMICalculator());
}

class BMICalculator extends StatefulWidget {
  const BMICalculator({super.key});

  @override
  State<BMICalculator> createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
  @override
  void initState() {
    print("INit Called");
    super.initState();
  }

  @override
  void dispose() {
    print("Dispose Called");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("Build Called ...");
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
        appBarTheme: AppBarTheme(backgroundColor: Colors.green),
        scaffoldBackgroundColor: Colors.green[100],
        sliderTheme: SliderThemeData(activeTickMarkColor: Colors.red),
      ),

      debugShowCheckedModeBanner: false,
      home: InputBmiScreen(),
    );
  }
}
