import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Feature/Home/widget/item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Body extends StatelessWidget {
  const Body({
    super.key,
    required this.isMale,
    required this.height,
    required this.weight,
    required this.age,
    required this.onGenderChanged,
    required this.onHeightChanged,
    required this.onWeightChanged,
    required this.onAgeChanged,
  });

  final bool isMale;
  final double height;
  final int weight;
  final int age;
  final ValueChanged<bool> onGenderChanged;
  final ValueChanged<double> onHeightChanged;
  final ValueChanged<int> onWeightChanged;
  final ValueChanged<int> onAgeChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ItemCard(
                    icon: Icons.male,
                    title: 'Male',
                    isSelected: isMale,
                    onTap: () => onGenderChanged(true),
                  ),
                ),
                SizedBox(width: 9.w),
                Expanded(
                  child: ItemCard(
                    icon: Icons.female,
                    title: 'Female',
                    isSelected: !isMale,
                    onTap: () => onGenderChanged(false),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          BigCard(
            height: height,
            onChanged: onHeightChanged,
          ),
          SizedBox(height: 20.h),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ItemCard2(
                    title: 'Weight',
                    value: weight,
                    cardColor: AppColor.left,
                    onDecrement: () {
                      if (weight > 1) onWeightChanged(weight - 1);
                    },
                    onIncrement: () => onWeightChanged(weight + 1),
                  ),
                ),
                SizedBox(width: 9.w),
                Expanded(
                  child: ItemCard2(
                    title: 'Age',
                    value: age,
                    cardColor: AppColor.right,
                    onDecrement: () {
                      if (age > 1) onAgeChanged(age - 1);
                    },
                    onIncrement: () => onAgeChanged(age + 1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
