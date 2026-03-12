import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:task/constants/app_colors.dart';
import 'package:task/constants/app_styles.dart';
import 'package:task/models/food_item.dart';
import 'package:task/screens/meal_screen.dart';
import 'package:task/widgets/atmosphere_section.dart';
import 'package:task/widgets/food_card.dart';
import 'package:task/widgets/restaurant_header.dart';

class RestaurantScreen extends StatelessWidget {
  final List<FoodItem> foodItems = [
    FoodItem(
      name: 'Sushi Roll',
      imageUrl: 'assets/images/meal1.png',
      price: 12,
      isTrending: true,
    ),
    FoodItem(
      name: 'Salmon Nigiri',
      imageUrl: 'assets/images/meal2.png',
      price: 15,
      isTrending: false,
    ),
    FoodItem(
      name: 'Salmon Nigiri',
      imageUrl: 'assets/images/meal3.png',
      price: 15,
      isTrending: false,
    ),
    FoodItem(
      name: 'Salmon Nigiri',
      imageUrl: 'assets/images/meal1.png',
      price: 15,
      isTrending: false,
    ),
  ];

  RestaurantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              RestaurantHeader(
                backgroundImage: 'assets/images/rest_header.png',
                profileImage: 'assets/images/profile.png',
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lorem',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.offwhiteColor,
                        fontFamily: 'Satoshi',
                      ),
                    ),
                    ShaderMask(
                      shaderCallback: (bounds) =>
                          LinearGradient(
                            colors: [Color(0xFFE4B679), Color(0xFFFEE5C4)],
                          ).createShader(
                            Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                          ),
                      child: Text('CENO', style: AppStyles.goldText24Bold),
                    ),

                    SizedBox(height: 4.h),
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit.\nSed do eiusmod tempor incididunt ut labore et dolore magna aliqua.\nLorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ',
                      style: AppStyles.whiteText24w500,
                    ),
                    SizedBox(height: 16),
                    AtmosphereSection(),
                    SizedBox(height: 16),
                    Text(
                      'Food Menu',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    SizedBox(height: 8),
                    StaggeredGrid.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      children: [
                        StaggeredGridTile.count(
                          crossAxisCellCount: 1,
                          mainAxisCellCount: 0.9,
                          child: FoodCard(
                            item: foodItems[0],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MealScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        StaggeredGridTile.count(
                          crossAxisCellCount: 1,
                          mainAxisCellCount: 1.2,
                          child: FoodCard(item: foodItems[1]),
                        ),
                        StaggeredGridTile.count(
                          crossAxisCellCount: 1,
                          mainAxisCellCount: 1.2,
                          child: FoodCard(item: foodItems[2]),
                        ),
                        StaggeredGridTile.count(
                          crossAxisCellCount: 1,
                          mainAxisCellCount: 0.9,
                          child: FoodCard(item: foodItems[3]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
