import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class AcademicsWidget extends StatelessWidget {
  const AcademicsWidget({
    super.key,
    required this.image,
    required this.name,
    required this.count,
    required this.onTap,
  });
  final String image;
  final String name;
  final String count;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          // padding: EdgeInsets.only(top: 40),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.cardBorder),
            borderRadius: BorderRadius.circular(30),
            color: AppColors.backgroundColor,
          ),

          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(30),
            child: Padding(
              padding: const EdgeInsets.only(top: 35.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CustomText(
                      text: name,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: CustomText(
                      text: count,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.cardText,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.themeGradient,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.all(10),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: onTap,
                          child: CustomText(
                            text: 'Details',
                            color: AppColors.backgroundColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Positioned(
          left: 0,
          right: 0,
          bottom: 85,
          child: Container(
            height: 50,
            width: 50,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.iconGradient,
            ),
            child: Center(child: Image.asset(image, height: 30, width: 30)),
          ),
        ),
      ],
    );
  }
}
