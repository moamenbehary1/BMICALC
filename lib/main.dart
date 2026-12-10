import 'package:bmi/Core/app_color.dart';
import 'package:bmi/Feature/Home/view/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      splitScreenMode: false,
      minTextAdapt: false,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BMI Calculator',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: AppColor.background,
          canvasColor: AppColor.background,
        ),
        home: const Home(),
      ),
    );
  }
}
