import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class SubmittedAssignmentTeacherCard extends StatelessWidget {
  const SubmittedAssignmentTeacherCard({
    super.key,
    required this.size,
    required this.title,
    required this.desc,
    required this.assDate,
    required this.submitDate,
    required this.subject,
    required this.onTap,
    required this.onDelete,
    this.onEdit,
    required this.name,
  });

  final Size size;
  final String title;
  final String desc;
  final String assDate;
  final String submitDate;
  final String subject;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback? onEdit;
  final String name;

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
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/ward_profile.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    /// TEXT AREA
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// TITLE + STATUS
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
                                    const SizedBox(height: 4),
                                    CustomText(
                                      text: 'Updated on $assDate',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.profilegreyText,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              /// STATUS
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor.withOpacity(
                                    0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      height: 10,
                                      width: 10,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.green,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    CustomText(
                                      text: 'Active',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          /// SUBJECT
                          CustomText(
                            text: subject,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // CustomText(
                //   text: desc,
                //   fontSize: 13,
                //   fontWeight: FontWeight.w400,
                //   color: AppColors.profilegreyText,
                //   maxLines: 2,
                //   overflow: TextOverflow.ellipsis,
                //   lineHeight: 1.4,
                // ),

                // const SizedBox(height: 10),
                Row(
                  children: [
                    CustomText(
                      text: 'ASSIGNED ON: ',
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
                const SizedBox(height: 5),
                Row(
                  children: [
                    CustomText(
                      text: 'Update By: ',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    CustomText(
                      text: name,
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
                  onTap: onEdit,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: AppColors.themeGradient,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            'assets/images/subject_svg.svg',
                            color: AppColors.backgroundColor,
                            height: 16,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Edit',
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
                  onTap: onDelete,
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
                          Icon(Icons.delete, size: 18, color: Colors.white),
                          SizedBox(width: 5),
                          Text(
                            'Delete',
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
