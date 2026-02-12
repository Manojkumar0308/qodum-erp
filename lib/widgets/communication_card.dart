import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class CommunicationCard extends StatelessWidget {
  const CommunicationCard({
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
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: AppColors.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  gradient: AppColors.iconGradient,
                ),
                child: Center(child: Image.asset(image, height: 30, width: 30)),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: 5),
                  CustomText(
                    text: count,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppColors.cardText,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
