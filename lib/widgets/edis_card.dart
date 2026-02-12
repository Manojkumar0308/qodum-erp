import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class EdisCard extends StatelessWidget {
  const EdisCard({
    super.key,
    required this.image,
    required this.name,
    required this.onTap,
  });
  final String image;
  final String name;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Card(
            color: AppColors.backgroundColor,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15.0,
                vertical: 10,
              ),
              child: Center(child: Image.asset(image, height: 30, width: 30)),
            ),
          ),
        ),
        SizedBox(height: 8),
        CustomText(
          text: name,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.cardText,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
