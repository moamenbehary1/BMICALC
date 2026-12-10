import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Feature/Home/view/coustom/body_sec_screen.dart';
import 'package:bmi/Feature/Home/widget/custom_app_bar.dart';
import 'package:bmi/Feature/Home/widget/custom_bottom_button.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.bmi});

  final double bmi;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Column(
        children: [
          const CustomAppBar(),
          Expanded(
            child: BodySecScreen(bmi: bmi),
          ),
          CustomBottomButton(
            title: 'Re - Calculate',
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
