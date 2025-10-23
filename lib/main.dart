import 'package:assignment_2/screen/course_view_screen.dart';
import 'package:assignment_2/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/get_navigation.dart';

void main() {
  runApp(ScreenUtilInit(designSize: Size(360, 690), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Color(0xFFf9f9fa)),
      initialRoute: "home",
      routes: {
        "home": (context) => HomeScreen(),
        "course": (context) => CourseViewScreen(),
      },
    );
  }
}
