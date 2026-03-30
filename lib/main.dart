import 'package:bmi_calculator_03/custom_container.dart';
import 'package:bmi_calculator_03/input_bmi_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(BMICalculator());
}

class BMICalculator extends StatelessWidget {
  BMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    print("Build Called ...");
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InputBmiScreen(),
    );
  }
}
