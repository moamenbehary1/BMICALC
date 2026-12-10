import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Core/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomButton extends StatelessWidget {
  const CustomBottomButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.deeprog,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 100.h,
          width: double.infinity,
          child: Center(
            child: Text(
              title,
              style: AppTextStyle.textSemiBold.copyWith(
                color: AppColor.white,
                fontSize: 32.sp,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
