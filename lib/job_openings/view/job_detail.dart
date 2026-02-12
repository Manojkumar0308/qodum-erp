import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quodum_school_erp/job_openings/model/job_model.dart';
import 'package:quodum_school_erp/widgets/custom_button.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import 'package:share_plus/share_plus.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';

class JobDetail extends StatefulWidget {
  const JobDetail({super.key, required this.jobModel});
  final JobModel jobModel;

  @override
  State<JobDetail> createState() => _JobDetailState();
}

class _JobDetailState extends State<JobDetail> {
  String _buildShareText() {
    final job = widget.jobModel;

    return '''
📢 *Job Opening*

👩‍🏫 *Title:* ${job.title}
🏫 *Classes:* ${job.classes}
💼 *Experience:* ${job.exp} Years
💰 *Salary:* ${job.salary}

🗓 *Posted:* ${job.postedAgo}
📅 *Last Date:* ${job.lastDate}
👥 *Openings:* 3

📝 *Job Description*
We are looking for a passionate teacher with relevant qualifications and experience.

🔑 *Key Responsibilities*
${job.keyResponsibilities.map((e) => "• $e").join("\n")}

🎓 *Qualifications & Experience*
${job.qualifications.map((e) => "• $e").join("\n")}

📌 Apply soon!
''';
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: CustomAppBar(title: 'Job Detail'),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // CustomAppbar(size: size, screen: "Job Detail", showIcon: false),
              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: size.width,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(
                                0.08,
                              ), // soft shadow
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Job Title & Classes
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomText(
                                            text: widget.jobModel.title,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          const SizedBox(height: 8),
                                          CustomText(
                                            text: widget.jobModel.classes,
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
                                          border: Border.all(
                                            color: AppColors.profileDivider,
                                          ),
                                          color: AppColors.backgroundColor,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(5.0),
                                          child: Image.asset(
                                            'assets/images/qodum_logo.png',
                                          ),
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
                                Icon(
                                  Icons.work_outline,
                                  size: 15,
                                  color: Colors.black54,
                                ),
                                SizedBox(width: 5),
                                CustomText(
                                  text:
                                      '${widget.jobModel.exp} Yrs | ${widget.jobModel.salary}',
                                  fontSize: 13,
                                  color: AppColors.cardText,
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
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textPrimary,
                                ),
                                CustomText(
                                  text: widget.jobModel.postedAgo,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textSecondary,
                                ),
                                CustomText(
                                  text: ' | ',
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                                Row(
                                  children: [
                                    CustomText(
                                      text: "Openings: ",
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    // const SizedBox(width: 8),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2.0),
                                      child: CustomText(
                                        text: "3",
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),

                                    // const SizedBox(width: 8),
                                  ],
                                ),

                                CustomText(
                                  text: ' | ',
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                                Row(
                                  children: [
                                    CustomText(
                                      text: "Closing: ",
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    // const SizedBox(width: 8),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2.0),
                                      child: CustomText(
                                        text: widget.jobModel.lastDate,
                                        fontSize: 12,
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
                      SizedBox(height: 25),
                      CustomText(
                        text: 'Job Description',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 10),
                      CustomText(
                        text:
                            'We are looking for a Social Studies Teacher with a passion for teaching and a B.Ed. qualification. We welcome those with prior teaching experience, preferably in the CBSE board. The ideal candidate will create an engaging, student-centered classroom environment.',
                        fontSize: 14,
                        lineHeight: 1.5,
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Key Responsibilities',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.jobModel.keyResponsibilities.map((
                          item,
                        ) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "•  ",
                                  style: TextStyle(fontSize: 16, height: 1.4),
                                ),
                                Expanded(
                                  child: CustomText(
                                    text: '$item.',
                                    fontSize: 14,
                                    lineHeight: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Qualifications & Experience',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.jobModel.qualifications.map((item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "•  ",
                                  style: TextStyle(fontSize: 16, height: 1.4),
                                ),
                                Expanded(
                                  child: CustomText(
                                    text: '$item.',
                                    fontSize: 14,
                                    lineHeight: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: AppColors.themeGradient,
                    ),
                    child: Center(
                      child: CustomText(
                        text: 'Apply Now',
                        fontSize: 16,
                        color: AppColors.backgroundColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      final shareText = _buildShareText();
                      Share.share(shareText);
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.primaryColor,
                          width: 2,
                        ),
                        color: AppColors.backgroundColor,
                      ),
                      child: Center(
                        child: CustomText(
                          text: 'Share',
                          fontSize: 16,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
