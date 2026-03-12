import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task/constants/app_colors.dart';
import 'package:task/constants/app_styles.dart';
import 'package:task/widgets/prepration_section.dart';
import 'package:task/widgets/price_order_section.dart';
import 'package:task/widgets/restaurant_header.dart';

class MealScreen extends StatelessWidget {
  const MealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RestaurantHeader(
                      backgroundImage: 'assets/images/meal1.png',
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 8.h),
                          Text(
                            'Main Course',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                              fontFamily: 'Satoshi',
                            ),
                          ),
                          ShaderMask(
                            shaderCallback: (bounds) =>
                                LinearGradient(
                                  colors: [
                                    Color(0xFFE4B679),
                                    Color(0xFFFEE5C4),
                                  ],
                                ).createShader(
                                  Rect.fromLTWH(
                                    0,
                                    0,
                                    bounds.width,
                                    bounds.height,
                                  ),
                                ),
                            child: Text(
                              'Tenderloin Steak with Grilled\nVegetables & Fries',
                              style: AppStyles.goldText24Bold,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit.\nSed do eiusmod tempor incididunt ut labore et dolore magna aliqua.\nLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
                            style: AppStyles.whiteText24w500,
                          ),
                          SizedBox(height: 16.h),
                          PreparationSection(
                            time: '20 minutes',
                            servingSize: '1',
                          ),
                          SizedBox(height: 28.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: AppColors.blackColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    offset: Offset(0, -2),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: PriceOrderSection(
                price: '45.95 JD',
                note: '+ tax & service',
                onOrder: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
