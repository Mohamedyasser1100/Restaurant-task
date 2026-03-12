import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/constants/app_colors.dart';

class AtmosphereSection extends StatelessWidget {
  const AtmosphereSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      'assets/images/Atmosphere.png',
      'assets/images/Atmosphere.png',
      'assets/images/Atmosphere.png',
      'assets/images/Atmosphere.png',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Atmosphere',
          style: TextStyle(fontSize: 18.sp, color: AppColors.offwhiteColor),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: 239.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.asset(
                    images[index],
                    height: 239.h,
                    width: 280.w,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
