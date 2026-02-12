import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.onTap,
    required this.title,
    required this.desc,
    required this.date,
    required this.time,
    required this.type,
    required this.isNotice,
  });
  final String title;
  final String desc;
  final String date;
  final String time;
  final String type;
  final VoidCallback onTap;
  final bool isNotice;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width,
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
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
      child: Padding(
        padding: EdgeInsetsGeometry.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 50,
                  width: 50,
                  padding: EdgeInsets.all(0.8),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.profileDivider),
                    borderRadius: BorderRadius.circular(5),

                    // shape: BoxShape.circle,
                  ),
                  child: Image.asset('assets/images/notice_illustration.png'),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// TITLE + DATE
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: title,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 3),
                                CustomText(
                                  text: desc,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.profilegreyText,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                InkWell(
                  onTap: onTap,
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.profileDivider,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.navigate_next,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Divider(color: AppColors.profileDivider),
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomText(
                          text: 'Date',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: 4),
                        CustomText(
                          text: date,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.profilegreyText,
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(color: AppColors.profileDivider),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomText(
                          text: 'Time',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: 4),
                        CustomText(
                          text: time,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.profilegreyText,
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(color: AppColors.profileDivider),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomText(
                          text: 'Type',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: 4),
                        CustomText(
                          text: type,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.profilegreyText,
                        ),
                      ],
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
