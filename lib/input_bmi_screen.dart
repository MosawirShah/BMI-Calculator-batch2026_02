import 'package:bmi_calculator_03/custom_container.dart';
import 'package:bmi_calculator_03/result_bmi_screen.dart';
import 'package:flutter/material.dart';

class InputBmiScreen extends StatefulWidget {
  const InputBmiScreen({super.key});

  @override
  State<InputBmiScreen> createState() => _InputBmiScreenState();
}

enum GenderType { male, female }

class _InputBmiScreenState extends State<InputBmiScreen> {
  int height = 150;
  int weight = 60;
  int age = 20;

  Color inactiveColor = Colors.teal;
  Color activeColor = Colors.teal.shade200;

  Color appBarColor = Colors.green;

  GenderType selectedGender = GenderType.male;

  changeTheme() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.green[100],
      appBar: AppBar(
        title: Text(
          "BMI Calculator",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [Switch(value: true, onChanged: changeTheme())],
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedGender = GenderType.male;
                      });
                    },
                    child: CustomContainer(
                      colour: selectedGender == GenderType.male
                          ? activeColor
                          : inactiveColor,
                      containerWidget: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.male, size: 130, color: Colors.white),
                          Text(
                            "Male",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedGender = GenderType.female;
                      });
                    },
                    child: CustomContainer(
                      colour: selectedGender == GenderType.female
                          ? activeColor
                          : inactiveColor,

                      containerWidget: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(Icons.female, size: 130, color: Colors.white),
                          Text(
                            "Female",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          ////This is 2nd WIdget
          Expanded(
            child: CustomContainer(
              colour: inactiveColor,
              containerWidget: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Height",
                    style: TextStyle(color: Colors.white60, fontSize: 18),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        height.toString(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "cm",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  Slider(
                    min: 120,
                    max: 180,
                    value: height.toDouble(),
                    thumbColor: Colors.white,
                    inactiveColor: Colors.white60,
                    // activeColor: Colors.white,
                    onChanged: (value) {
                      setState(() {
                        height = value.toInt();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: CustomContainer(
                    colour: inactiveColor,
                    containerWidget: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "WEIGHT",
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          weight.toString(),
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (weight >= 40) {
                                    weight--;
                                  } else {
                                    print("LIM");
                                  }
                                });
                              },
                              child: Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: Icon(Icons.remove),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (weight <= 80) {
                                    weight++;
                                  } else {
                                    print("LIMIT EXCEEDED");
                                  }
                                });
                              },
                              child: Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: Icon(Icons.add),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: CustomContainer(
                    colour: inactiveColor,
                    containerWidget: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "AGE",
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          age.toString(),
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (age >= 0) {
                                    age--;
                                  } else {
                                    print("LIM");
                                  }
                                });
                              },
                              child: Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: Icon(Icons.remove),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (age <= 100) {
                                    age++;
                                  } else {
                                    print("LIMIT EXCEEDED");
                                  }
                                });
                              },
                              child: Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: Icon(Icons.add),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => ResultBmiScreen()),
              );
            },
            child: Container(
              height: 100,
              width: double.infinity,
              color: appBarColor,
              child: Center(
                child: Text(
                  "Calculate",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
