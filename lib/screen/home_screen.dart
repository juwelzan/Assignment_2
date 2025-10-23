// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors_in_immutables, invalid_use_of_protected_member

import 'package:assignment_2/controller/controller.dart';
import 'package:assignment_2/widget_helper/SliverPersistentHeader.dart';

import 'package:assignment_2/widget_helper/slivergrid_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put<Controller>(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Color(0xFFd0d5dd),
              pinned: true,
              centerTitle: true,
              title: Text("Assignment 2"),
              titleTextStyle: TextStyle(
                fontSize: 25.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SliverGap(10.h),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 40.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.network(
                      "https://cdn.ostad.app/public/upload/2023-08-07T04-54-15.325Z-broadcast-line-red.svg",
                      width: 40.w,
                    ),
                    Gap(3.w),
                    Text(
                      "আপকামিং লাইভ কোর্স",
                      style: TextStyle(
                        fontSize: 23.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverGap(10.h),
            SliverPersistentHeader(
              pinned: true,
              delegate: Sliverpersistentheader(),
            ),

            SliverPadding(
              padding: EdgeInsets.only(
                right: 5.sp,
                left: 5.sp,
                top: 10.sp,
                bottom: 20.sp,
              ),
              sliver: SlivergridBuilder(
                prodactData: controller.filterProduct.value,
              ),
            ),
          ],
        );
      }),
    );
  }
}
