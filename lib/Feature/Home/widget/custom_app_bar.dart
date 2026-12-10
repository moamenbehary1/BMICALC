import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Core/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, this.title = 'BMI Calculator'});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.left,
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withAlpha(25),
            spreadRadius: 0,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 50.h,
          child: Center(
            child: Text(
              title,
              style: AppTextStyle.textSemiBold.copyWith(color: AppColor.white),
            ),
          ),
        ),
      ),
    );
  }
}
