import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_text.dart';

class AdmissionExamResult extends StatelessWidget {
  const AdmissionExamResult({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Exam Result'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/school_logo.png',
                            height: 60,
                            width: 60,
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 5.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CustomText(
                                    text: "THE PILLAR PUBLIC SCHOOL",
                                    fontSize: 18,
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w700,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 4),
                                  CustomText(
                                    text:
                                        "Rajendra Nagar, Sector 4 Ghaziabad, Uttar Pradesh – 201001",
                                    fontSize: 12,
                                    color: Colors.black,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    lineHeight: 1.3,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(height: 16),

                      _resultRow(context, "Student Name", "Anjali Kumar Gupta"),
                      _resultRow(context, "Registration No", "REG202600145"),
                      _resultRow(context, "Class: ", "XI"),

                      Divider(height: 16),

                      _resultRow(context, "Maximum Marks", "100"),
                      _resultRow(context, "Marks Obtained", "72"),
                      Divider(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: "Result Status",
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          CustomText(
                            text: "PASS",
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resultRow(BuildContext context, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final titleWidth = constraints.maxWidth * 0.4;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: titleWidth,
                child: CustomText(
                  text: title,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              CustomText(text: ": ", fontSize: 14, fontWeight: FontWeight.w600),
              Expanded(
                child: CustomText(
                  text: value,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
