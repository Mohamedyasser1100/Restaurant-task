import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RestaurantHeader extends StatelessWidget {
  final String backgroundImage;
  final String? profileImage;

  const RestaurantHeader({
    super.key,
    required this.backgroundImage,
    this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 260.h,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(backgroundImage),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 16.h,
          left: 16.w,
          right: 16.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: Colors.black54,
                child: Icon(Icons.arrow_back, color: Colors.white),
              ),
              if (profileImage != null)
                CircleAvatar(
                  backgroundColor: Colors.black54,
                  backgroundImage: AssetImage(profileImage!),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
