import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class CourseViewScreen extends StatelessWidget {
  const CourseViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var courseData = ModalRoute.of(context)!.settings.arguments as Map;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            iconTheme: IconThemeData(color: Colors.white),
            expandedHeight: 160.h,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: courseData["index"],
                child: Image.network(courseData["img"], fit: BoxFit.cover),
              ),
            ),
          ),
          SliverGap(20.h),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 30.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.network(
                    "https://cdn.ostad.app/public/upload/2023-08-07T04-54-15.325Z-broadcast-line-red.svg",
                    width: 40.w,
                  ),
                  Gap(3.w),
                  Text(
                    "লাইভ কোর্স",
                    style: TextStyle(
                      fontSize: 23.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverGap(20.h),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(left: 5.r, right: 5.r),
              child: Text(
                textAlign: TextAlign.center,
                courseData["dis"],
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
