import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Core/app_text_style.dart';
import 'package:bmi/Feature/Home/widget/inc_count.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        constraints: BoxConstraints(minHeight: 170.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.left : AppColor.right,
          borderRadius: BorderRadius.circular(12.r),
          border: isSelected
              ? Border.all(color: AppColor.white, width: 2.w)
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Icon(icon, color: AppColor.white, size: 88.sp),
              ),
            ),
            SizedBox(height: 12.h),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title,
                style: AppTextStyle.textRegular.copyWith(color: AppColor.gray),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.height,
    required this.onChanged,
  });

  final double height;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 180.h),
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColor.right,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Height',
            style: AppTextStyle.textlight.copyWith(color: AppColor.gray),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                height.round().toString(),
                style: AppTextStyle.textBold.copyWith(color: AppColor.white),
              ),
              SizedBox(width: 2.w),
              Text(
                'cm',
                style: AppTextStyle.textMedium.copyWith(
                  color: AppColor.white,
                  fontSize: 15.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 2.h,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7.r),
              overlayShape: RoundSliderOverlayShape(overlayRadius: 16.r),
            ),
            child: Slider(
              value: height,
              min: 100,
              max: 220,
              onChanged: onChanged,
              activeColor: AppColor.deeprog,
              inactiveColor: AppColor.gray,
              thumbColor: AppColor.deeprog,
            ),
          ),
        ],
      ),
    );
  }
}

class ItemCard2 extends StatelessWidget {
  const ItemCard2({
    super.key,
    required this.title,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
    this.cardColor,
  });

  final String title;
  final int value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final Color? cardColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 170.h),
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: cardColor ?? AppColor.left,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: AppTextStyle.textlight.copyWith(color: AppColor.gray),
            ),
          ),
          SizedBox(height: 8.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value.toString(),
              style: AppTextStyle.textBold.copyWith(color: AppColor.white),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IncCount(icon: Icons.remove, onTap: onDecrement),
              IncCount(icon: Icons.add, onTap: onIncrement),
            ],
          ),
        ],
      ),
    );
  }
}
