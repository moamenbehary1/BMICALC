import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Core/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BodySecScreen extends StatelessWidget {
  const BodySecScreen({super.key, required this.bmi});

  final double bmi;

  (String, Color, String) _bmiFeedback() {
    if (bmi < 18.5) {
      return (
        'Underweight',
        Colors.amber,
        'You Have a Lower Than Normal Body Weight.\nTry to Eat a Bit More.',
      );
    } else if (bmi < 25) {
      return (
        'Normal',
        AppColor.green,
        'You Have a Normal Body Weight,\nGood Job.',
      );
    } else if (bmi < 30) {
      return (
        'Overweight',
        Colors.orange,
        'You Have a Higher Than Normal Body Weight.\nTry to Exercise More.',
      );
    } else {
      return (
        'Obese',
        AppColor.deeprog,
        'You Have a Much Higher Than Normal Body Weight.\nPlease Consult a Doctor.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final (status, statusColor, message) = _bmiFeedback();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Result',
            style: AppTextStyle.textBold.copyWith(
              color: AppColor.white,
              fontSize: 40.sp,
            ),
          ),
          SizedBox(height: 25.h),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
              decoration: BoxDecoration(
                color: AppColor.right,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        status,
                        style: AppTextStyle.textBold.copyWith(
                          color: statusColor,
                          fontSize: 20.sp,
                        ),
                      ),
                      SizedBox(height: 33.h),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          bmi.toStringAsFixed(1),
                          style: AppTextStyle.textBold.copyWith(
                            color: AppColor.white,
                            fontSize: 64.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 50.h),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.textMedium.copyWith(
                          color: AppColor.gray,
                          height: 1.4,
                        ),
                      ),
                    ],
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
