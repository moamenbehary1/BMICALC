import 'dart:math';

import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Core/app_page_route.dart';
import 'package:bmi/Feature/Home/view/coustom/body.dart';
import 'package:bmi/Feature/Home/view/result_screen.dart';
import 'package:bmi/Feature/Home/widget/custom_app_bar.dart';
import 'package:bmi/Feature/Home/widget/custom_bottom_button.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isMale = true;
  double height = 150;
  int weight = 60;
  int age = 26;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Column(
        children: [
          const CustomAppBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Body(
                isMale: isMale,
                height: height,
                weight: weight,
                age: age,
                onGenderChanged: (value) => setState(() => isMale = value),
                onHeightChanged: (value) => setState(() => height = value),
                onWeightChanged: (value) => setState(() => weight = value),
                onAgeChanged: (value) => setState(() => age = value),
              ),
            ),
          ),
          CustomBottomButton(
            title: 'Calculate',
            onTap: () {
              final bmi = weight / pow(height / 100, 2);
              Navigator.push(
                context,
                AppPageRoute(page: ResultScreen(bmi: bmi)),
              );
            },
          ),
        ],
      ),
    );
  }
}
