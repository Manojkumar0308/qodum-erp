import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';

class SmsView extends StatelessWidget {
  const SmsView({super.key});

  // Dummy SMS data
  static final List<Map<String, String>> smsList = [
    {
      'title': 'Fee Reminder',
      'description': 'Your school fee for April is pending. Please pay soon.',
      'date': '12/04/2025',
    },
    {
      'title': 'Holiday Notice',
      'description': 'School will remain closed tomorrow due to local holiday.',
      'date': '08/04/2025',
    },
    {
      'title': 'PTM Update',
      'description': 'Parent Teacher Meeting scheduled on Friday.',
      'date': '05/04/2025',
    },
    {
      'title': 'Exam Alert',
      'description': 'Unit test will start from next Monday.',
      'date': '01/04/2025',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'SMS'),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: smsList.length,
        itemBuilder: (context, index) {
          final sms = smsList[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// SMS ICON
                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryColor.withOpacity(0.1),
                  ),
                  child: const Icon(
                    Icons.sms,
                    color: AppColors.primaryColor,
                    size: 22,
                  ),
                ),

                const SizedBox(width: 12),

                /// SMS CONTENT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: sms['title']!,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(height: 4),
                      CustomText(
                        text: sms['description']!,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CustomText(
                          text: sms['date']!,
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
