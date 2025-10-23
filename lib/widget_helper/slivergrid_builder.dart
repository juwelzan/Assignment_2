import 'package:assignment_2/widget_helper/content_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SlivergridBuilder extends StatelessWidget {
  final List prodactData;
  const SlivergridBuilder({super.key, required this.prodactData});

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      itemCount: prodactData.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 5.w,
        mainAxisSpacing: 5.h,
        mainAxisExtent: 300,
      ),
      itemBuilder: (context, index) {
        var data = prodactData[index];
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              "course",
              arguments: {
                "img": data.imgLink,
                "batch": data.batch,
                "siit": data.siit,
                "dis": data.description,
                "timer": data.timer,
                "index": index,
              },
            );
          },
          child: ContentWidget(
            img: data.imgLink,
            batch: data.batch,
            siit: data.siit,
            dis: data.description,
            timer: data.timer,
            heroIndex: index,
          ),
        );
      },
    );
  }
}
