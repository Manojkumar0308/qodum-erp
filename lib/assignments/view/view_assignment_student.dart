import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_text.dart';

class ViewAssignmentStudent extends StatefulWidget {
  final Map<String, dynamic> assignmentData;
  const ViewAssignmentStudent({super.key, required this.assignmentData});

  @override
  State<ViewAssignmentStudent> createState() => _ViewAssignmentStudentState();
}

class _ViewAssignmentStudentState extends State<ViewAssignmentStudent> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final data = widget.assignmentData;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        title: data['subject'],
        showBackButton: true,
        borderRadius: 0,
        height: 130,
        actions: [
          Padding(
            padding: EdgeInsets.only(top: 26.0, right: 15),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(text: '🌟'),
                Padding(
                  padding: const EdgeInsets.only(top: 3.5),
                  child: CustomText(
                    text: ' ${data['grade']}',

                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.backgroundColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Container(
        height: size.height,
        width: size.width,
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

          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE CARD
                _infoCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              data['title'],
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // SizedBox(width: 20),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _chip("Assigned on", data['assignedDate']),

                          _chip("Submitted on", data['submitDate']),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// DESCRIPTION
                _sectionTitle("Description"),
                _infoCard(
                  child: Text(
                    data['description'],
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: AppColors.profilegreyText,
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                _sectionTitle("Feedback"),
                _infoCard(
                  child: Text(
                    "Good effort overall, but a little more clarity and detailed explanation would improve the assignment.",
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: AppColors.profilegreyText,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                /// ATTACHMENTS
                _sectionTitle("Attachments"),
                _infoCard(
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(data['attachments'].length, (
                      index,
                    ) {
                      final fileName = data['attachments'][index];

                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.tabBarBg,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.tabGreyTextColor.withOpacity(.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _fileIcon(fileName),
                              size: 18,
                              color: AppColors.primaryColor,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              fileName,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 🔹 Reusable Widgets

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _infoCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _chip(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.profilegreyText,
                  ),
                ),
              ],
            ),
          ],
        ),

        // SizedBox(height: 5),
      ],
    );
  }

  IconData _fileIcon(String fileName) {
    if (fileName.endsWith('.pdf')) {
      return Icons.picture_as_pdf;
    }
    return Icons.description;
  }
}
