import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class NotSubmitAssignmentCard extends StatelessWidget {
  const NotSubmitAssignmentCard({
    super.key,
    required this.size,
    required this.title,
    required this.desc,
    required this.assDate,
    required this.lastSubmitDate,
    required this.subject,
    required this.status,
  });
  final Size size;
  final String title;
  final String desc;
  final String assDate;
  final String lastSubmitDate;
  final String subject;
  final String status;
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
          Container(
            width: size.width * 0.3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(10)),
              color: Colors.red,
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 3, bottom: 3),
              child: Center(
                child: CustomText(
                  text: 'EXPIRED',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.backgroundColor,
                ),
              ),
            ),
          ),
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

                Row(
                  children: [
                    CustomText(
                      text: 'Last submission date: ',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    CustomText(
                      text: lastSubmitDate,
                      fontSize: 13,
                      color: AppColors.profilegreyText,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Row(
          //   children: [
          //     Expanded(
          //       child: GestureDetector(
          //         onTap: () {},
          //         child: Container(
          //           height: 40,
          //           decoration: BoxDecoration(
          //             gradient: AppColors.themeGradient,
          //             borderRadius: const BorderRadius.only(
          //               bottomLeft: Radius.circular(12),
          //             ),
          //           ),
          //           child: Center(
          //             child: Row(
          //               mainAxisSize: MainAxisSize.min,
          //               children: const [
          //                 Icon(Icons.visibility, size: 17, color: Colors.white),
          //                 SizedBox(width: 5),
          //                 Text(
          //                   'View',
          //                   style: TextStyle(
          //                     color: Colors.white,
          //                     fontWeight: FontWeight.w500,
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ),
          //       ),
          //     ),

          //     const SizedBox(width: 2),

          //     Expanded(
          //       child: GestureDetector(
          //         onTap: () {},
          //         child: Container(
          //           height: 40,
          //           decoration: BoxDecoration(
          //             gradient: AppColors.themeGradient,
          //             borderRadius: const BorderRadius.only(
          //               bottomRight: Radius.circular(12),
          //             ),
          //           ),
          //           child: Center(
          //             child: Row(
          //               mainAxisSize: MainAxisSize.min,
          //               children: const [
          //                 Icon(Icons.download, size: 18, color: Colors.white),
          //                 SizedBox(width: 5),
          //                 Text(
          //                   'Download',
          //                   style: TextStyle(
          //                     color: Colors.white,
          //                     fontWeight: FontWeight.w500,
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}
