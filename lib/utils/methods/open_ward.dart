import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../widgets/custom_text.dart';
import '../app_colors.dart';

void openWardBottomSheet(
  BuildContext context,
  List<Map<String, dynamic>> students,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// IOS HANDLE
            Container(
              height: 5,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 16),
            ListView.separated(
              itemCount: students.length,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              separatorBuilder: (_, __) =>
                  Divider(height: 1, color: AppColors.profileDivider),
              itemBuilder: (context, index) {
                final student = students[index];

                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      /// PROFILE IMAGE
                      CircleAvatar(
                        radius: 20,
                        backgroundImage: const AssetImage(
                          'assets/images/ward_profile.png',
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// NAME + CLASS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: student['name'],
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                            const SizedBox(height: 4),
                            CustomText(
                              text: 'Class: ${student['class']}',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: AppColors.feegreyText,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const Divider(),

            ListTile(
              onTap: () {
                context.push(RoutesName.newAdmissionRegister);
              },
              leading: Container(
                height: 36,
                width: 36,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.tabBarBg,
                ),
                child: const Icon(Icons.add),
              ),
              title: CustomText(
                text: 'Add another ward',
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}
