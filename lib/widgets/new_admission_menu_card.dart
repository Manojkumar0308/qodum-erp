import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class NewAdmissionMenuCards extends StatelessWidget {
  const NewAdmissionMenuCards({
    super.key,
    required this.image,
    required this.text,
  });
  final String image;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 120,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 0.8),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
          topRight: Radius.circular(15),
          bottomLeft: Radius.circular(15),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 4), // Shadow position
            spreadRadius: 2,
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.only(left: 6.0, right: 5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300, width: 0.8),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                  topRight: Radius.circular(5),
                  bottomLeft: Radius.circular(5),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Image.asset(image, fit: BoxFit.contain),
              ),
            ),
            SizedBox(height: 10),
            CustomText(
              text: text,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
