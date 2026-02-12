import 'package:flutter/material.dart';

import '../job_openings/model/job_model.dart';
import '../utils/app_colors.dart';
import 'custom_text.dart';

class JobListCard extends StatelessWidget {
  final JobModel job;
  final VoidCallback onTap;
  const JobListCard({super.key, required this.job, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size.width,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08), // soft shadow
              spreadRadius: 1,
              blurRadius: 10,
              offset: Offset(0, 4), // bottom shadow
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Job Title & Classes
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: job.title,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          const SizedBox(height: 8),
                          CustomText(
                            text: job.classes,
                            fontSize: 13,
                            color: AppColors.cardText,
                          ),
                        ],
                      ),

                      // Icon
                      Container(
                        height: 50,
                        width: 50,

                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.profileDivider),
                          color: AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image.asset('assets/images/qodum_logo.png'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.work_outline, size: 15, color: Colors.black54),
                SizedBox(width: 5),
                CustomText(
                  text: '${job.exp} Yrs | ${job.jobType}',
                  fontSize: 13,
                  color: AppColors.cardText,
                ),
              ],
            ),

            SizedBox(height: 8),

            Row(
              children: [
                Icon(
                  Icons.description_outlined,
                  size: 15,
                  color: Colors.black54,
                ),
                SizedBox(width: 5),
                Expanded(
                  child: CustomText(
                    text: job.description,
                    fontSize: 13,
                    color: AppColors.cardText,
                    // maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),

            Divider(),
            SizedBox(height: 8),
            Row(
              children: [
                CustomText(
                  text: "Posted: ",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
                CustomText(
                  text: job.postedAgo,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
                CustomText(
                  text: ' | ',
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
                Row(
                  children: [
                    CustomText(
                      text: "Openings: ",
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    // const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(top: 2.0),
                      child: CustomText(
                        text: "3",
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),

                    // const SizedBox(width: 8),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
