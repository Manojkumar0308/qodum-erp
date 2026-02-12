import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import 'package:quodum_school_erp/widgets/custom_button.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_text.dart';

class NotificationDetailData extends StatelessWidget {
  const NotificationDetailData({super.key, required this.notificationData});
  final Map<String, dynamic> notificationData;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final List attachments = notificationData['attachments'] ?? [];

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(
        title: 'Notification Details',
        borderRadius: 0,
        height: 130,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.themeGradient),
      ),
      bottomSheet: Container(
        height: size.height * 0.7,
        width: size.width,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 5,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// TITLE
              Text(
                notificationData['title'],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              /// DESCRIPTION
              Text(
                notificationData['description'],
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: AppColors.profilegreyText,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: _infoTile(
                      Icons.calendar_today,
                      notificationData['date'],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _infoTile(
                      Icons.access_time,
                      notificationData['time'],
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _infoTile(
                      Icons.category,
                      notificationData['type'] ?? notificationData['category'],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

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
                      for (int i = 0; i < attachments.length; i++) ...[
                        if (i > 0) const Divider(),
                        SizedBox(
                          height: 35,
                          width: size.width,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                attachments[i]['fileUrl'].endsWith('.pdf')
                                    ? Icons.picture_as_pdf
                                    : Icons.insert_drive_file,
                                size: 20,
                                color: AppColors.primaryColor,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: CustomText(
                                  text: attachments[i]['fileName'],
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
                                    gradient: AppColors.themeGradient,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: AppColors.backgroundColor,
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
              // Spacer(),
              // CustomButton(

              // ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: CustomButton(
            gradient: AppColors.themeGradient,
            borderRadius: 5,
            child: CustomText(
              text: 'Download',
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.backgroundColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.profileDivider.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primaryColor),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
