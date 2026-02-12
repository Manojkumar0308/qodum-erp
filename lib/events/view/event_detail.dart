import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/app_network_image.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';

class EventDetail extends StatelessWidget {
  const EventDetail({super.key, required this.eventDetail});
  final Map<String, dynamic> eventDetail;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(title: 'Event Detail', borderRadius: 0, height: 130),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.themeGradient),
      ),
      bottomSheet: Container(
        height: size.height * 0.86,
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
              Container(
                width: size.width,
                height: size.height * 0.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: AppNetworkImage(
                  imageUrl: eventDetail['image'],
                  width: size.width,
                  height: size.height * 0.18,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      SizedBox(height: 20),
                      CustomText(
                        text: eventDetail['title'],
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: 'Event Type',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 4),
                                CustomText(
                                  text: eventDetail['eventType'],
                                  fontSize: 13,

                                  color: AppColors.profilegreyText,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: 'Status',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 4),
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.green,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0,
                                      vertical: 2.8,
                                    ),
                                    child: CustomText(
                                      text: eventDetail['status']
                                          .toString()
                                          .toUpperCase(),
                                      fontSize: 10,

                                      color: AppColors.backgroundColor,
                                      textAlign: TextAlign.center,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),
                      CustomText(
                        text: 'Organizer',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: eventDetail['organizer'],
                        fontSize: 13,

                        color: AppColors.profilegreyText,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Registration',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: eventDetail['registrationRequired'] == true
                            ? 'Yes'
                            : 'No',
                        fontSize: 13,

                        color: AppColors.profilegreyText,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: 'Event Date',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 4),
                                CustomText(
                                  text: eventDetail['eventDate'],
                                  fontSize: 13,

                                  color: AppColors.profilegreyText,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: 'Event Time',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(height: 4),
                                CustomText(
                                  text: eventDetail['eventTime'],
                                  fontSize: 13,

                                  color: AppColors.profilegreyText,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Audience',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: eventDetail['audience'],
                        fontSize: 13,

                        color: AppColors.profilegreyText,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15),

                      CustomText(
                        text: 'Venue',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: eventDetail['venue'],
                        fontSize: 13,

                        color: AppColors.profilegreyText,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Decription',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: eventDetail['description'],
                        fontSize: 13,
                        lineHeight: 1.4,
                        color: AppColors.profilegreyText,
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
}
