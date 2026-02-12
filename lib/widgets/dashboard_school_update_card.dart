import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class SchoolUpdatesWidget extends StatelessWidget {
  const SchoolUpdatesWidget({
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
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // card rounded
      ),
      color: AppColors.backgroundColor,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10.0, top: 15),
              child: Container(
                height: 50,
                width: 50,
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  gradient: AppColors.iconGradient,
                ),
                child: Center(
                  child: Image.asset(
                    image,
                    height: 30,
                    width: 30,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: 7),
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  CustomText(
                    text: name,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  CustomText(
                    text: count,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppColors.cardText,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(gradient: AppColors.themeGradient),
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
    );
  }
}
