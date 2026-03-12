import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/constants/app_colors.dart';

class PreparationSection extends StatelessWidget {
  final String time;
  final String servingSize;

  const PreparationSection({
    super.key,
    required this.time,
    required this.servingSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preparation',
          style: TextStyle(fontSize: 18.sp, color: Colors.grey),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: AppColors.offwhiteColor.withOpacity(0.3),
                ),
              ),
              child: Center(
                child: Text(
                  time,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.offwhiteColor,
                    fontFamily: 'Satoshi',
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: AppColors.offwhiteColor.withOpacity(0.3),
                ),
              ),
              child: Center(
                child: Text(
                  'Serving Size: $servingSize',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.offwhiteColor,
                    fontFamily: 'Satoshi',
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
