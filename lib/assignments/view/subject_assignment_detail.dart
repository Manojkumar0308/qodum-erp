import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import '../../utils/app_colors.dart';

class SubjectAssignMentDetail extends StatelessWidget {
  final Map<String, dynamic> subjectAssignmentData;
  const SubjectAssignMentDetail({
    super.key,
    required this.subjectAssignmentData,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final List attachments = subjectAssignmentData['attachments'] ?? [];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        appBar: CustomAppBar(title: 'Assignment', borderRadius: 0, height: 130),
        resizeToAvoidBottomInset: false,
        extendBodyBehindAppBar: true,
        body: Container(
          decoration: BoxDecoration(gradient: AppColors.themeGradient),
        ),
        bottomSheet: Material(
          color: Colors.transparent,
          child: Container(
            height: size.height * 0.86,
            width: size.width,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// TOP PROFILE SECTION
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    image: const DecorationImage(
                                      image: AssetImage(
                                        'assets/images/ward_profile.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),

                                /// TEXT AREA
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      /// TITLE + STATUS
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          /// TITLE + DATE
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                CustomText(
                                                  text:
                                                      subjectAssignmentData['name'],
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                const SizedBox(height: 4),
                                                CustomText(
                                                  text:
                                                      'Class: ${subjectAssignmentData['class']} | Roll No: ${subjectAssignmentData['roll']}',
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      AppColors.profilegreyText,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 4),

                                      /// SUBJECT
                                      CustomText(
                                        text: subjectAssignmentData['subject'],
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

                            const SizedBox(height: 20),

                            /// DATE SECTION
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomText(
                                      text: 'Assigned on',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    const SizedBox(height: 2),
                                    CustomText(
                                      text:
                                          subjectAssignmentData['assignedDate'],
                                      fontSize: 13,
                                      color: AppColors.profilegreyText,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      lineHeight: 1.5,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomText(
                                      text: 'Submitted on',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    const SizedBox(height: 2),
                                    CustomText(
                                      text: '08 May,2025',
                                      fontSize: 13,
                                      color: AppColors.profilegreyText,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      lineHeight: 1.5,
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            /// DESCRIPTION SECTION
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: CustomText(
                                text: 'Description',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              constraints: BoxConstraints(
                                maxHeight: size.height * 0.3,
                              ),
                              child: SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                child: CustomText(
                                  text: subjectAssignmentData['description'],
                                  fontSize: 13,
                                  color: AppColors.profilegreyText,
                                  maxLines: null,
                                  lineHeight: 1.5,
                                ),
                              ),
                            ),

                            /// ATTACHMENTS SECTION
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: CustomText(
                                text: 'Attachments',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            if (attachments.isNotEmpty)
                              Container(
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
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  children: [
                                    for (
                                      int i = 0;
                                      i < attachments.length;
                                      i++
                                    ) ...[
                                      if (i > 0) const Divider(),
                                      SizedBox(
                                        height: 35,
                                        width: size.width,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              attachments[i].endsWith('.pdf')
                                                  ? Icons.picture_as_pdf
                                                  : Icons.insert_drive_file,
                                              size: 20,
                                              color: AppColors.primaryColor,
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: CustomText(
                                                text: attachments[i],
                                                fontSize: 13,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {},
                                              child: Container(
                                                height: 30,
                                                width: 30,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  gradient:
                                                      AppColors.themeGradient,
                                                ),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.arrow_forward_ios,
                                                    size: 16,
                                                    color: AppColors
                                                        .backgroundColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            if (attachments.isEmpty)
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(height: 20),
                                    Image.asset(
                                      'assets/images/not_found.png',
                                      height: 150,
                                      width: 150,
                                    ),
                                    SizedBox(height: 10),
                                    CustomText(
                                      text: 'No attachments available',
                                      fontSize: 13,
                                      color: AppColors.profilegreyText,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),

                            /// SPACER TO PUSH CONTENT UP
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
