import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class SubmittedAssignmentCard extends StatelessWidget {
  const SubmittedAssignmentCard({
    super.key,
    required this.size,
    required this.title,
    required this.desc,
    required this.assDate,
    required this.submitDate,
    required this.subject,
    required this.onTap,
  });

  final Size size;
  final String title;
  final String desc;
  final String assDate;
  final String submitDate;
  final String subject;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// CONTENT
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: title,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 10),
                    CustomText(
                      text: subject,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                CustomText(
                  text: desc,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.profilegreyText,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  lineHeight: 1.4,
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    CustomText(
                      text: 'Assigned on: ',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    CustomText(
                      text: assDate,
                      fontSize: 13,
                      color: AppColors.profilegreyText,
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                /// SUBMIT DATE
                Row(
                  children: [
                    CustomText(
                      text: 'To be submitted on: ',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    CustomText(
                      text: submitDate,
                      fontSize: 13,
                      color: AppColors.profilegreyText,
                    ),
                  ],
                ),
              ],
            ),
          ),

          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onTap,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: AppColors.themeGradient,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.visibility, size: 17, color: Colors.white),
                          SizedBox(width: 5),
                          Text(
                            'View',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 2),

              Expanded(
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: AppColors.themeGradient,
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.download, size: 18, color: Colors.white),
                          SizedBox(width: 5),
                          Text(
                            'Download',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
