import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class ChatListTile extends StatelessWidget {
  const ChatListTile({
    super.key,
    required this.onTap,
    required this.image,
    required this.lastMessage,
    required this.unseenCount,
    required this.name,
    required this.lastMsgTime,
  });
  final VoidCallback onTap;
  final String image;
  final String lastMessage;
  final String unseenCount;
  final String name;
  final String lastMsgTime;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: size.width,
        child: Padding(
          padding: EdgeInsetsGeometry.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: ClipOval(
                      child: Image.asset(image, fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text: name,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),

                            Container(
                              height: 18,
                              width: 18,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.progressBarColor,
                              ),
                              child: Center(
                                child: CustomText(
                                  text: unseenCount,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.backgroundColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: CustomText(
                                text: lastMessage,
                                fontSize: 12,
                                color: AppColors.profilegreyText,
                                fontWeight: FontWeight.w400,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(width: 20),
                            CustomText(
                              text: lastMsgTime,
                              fontSize: 12,
                              color: AppColors.profilegreyText,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
