import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../widgets/chat_list_widget.dart';
import '../../widgets/custom_appBar.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key, required this.isBottomNav});
  final bool isBottomNav;
  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final List<Map<String, String>> chatList = [
    {
      'name': 'School Admin',
      'image': 'assets/images/ward_profile.png',
      'lastMessage':
          'Please submit the fees by tomorrow and this will be not tolerated again.',
      'unseenCount': '2',
      'lastMsgTime': '10:30 AM',
    },
    {
      'name': 'Class Teacher',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Homework uploaded for today',
      'unseenCount': '1',
      'lastMsgTime': '09:15 AM',
    },
    {
      'name': 'Accounts Dept',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Fee receipt has been generated',
      'unseenCount': '0',
      'lastMsgTime': 'Yesterday',
    },
    {
      'name': 'Transport Office',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Bus will arrive 10 minutes late',
      'unseenCount': '3',
      'lastMsgTime': 'Yesterday',
    },
    {
      'name': 'Library',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Please return the issued book',
      'unseenCount': '1',
      'lastMsgTime': 'Monday',
    },
    {
      'name': 'Sports Teacher',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Practice is cancelled today',
      'unseenCount': '0',
      'lastMsgTime': 'Monday',
    },
    {
      'name': 'Exam Cell',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Admit card is available now',
      'unseenCount': '4',
      'lastMsgTime': 'Sunday',
    },
    {
      'name': 'Principal Office',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Parent meeting on Friday',
      'unseenCount': '2',
      'lastMsgTime': 'Sunday',
    },
    {
      'name': 'Canteen',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Menu updated for this week',
      'unseenCount': '0',
      'lastMsgTime': 'Saturday',
    },
    {
      'name': 'Hostel Warden',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Attendance will be taken tonight',
      'unseenCount': '1',
      'lastMsgTime': 'Saturday',
    },
    {
      'name': 'IT Support',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'App update available on Play Store',
      'unseenCount': '5',
      'lastMsgTime': 'Friday',
    },
    {
      'name': 'Reception',
      'image': 'assets/images/ward_profile.png',
      'lastMessage': 'Documents are ready for pickup',
      'unseenCount': '2',
      'lastMsgTime': 'Friday',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(
        title: 'Message',
        showBackButton: widget.isBottomNav ? false : true,
      ),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: ListView.separated(
              itemCount: chatList.length,
              separatorBuilder: (context, index) =>
                  Divider(color: AppColors.profileDivider),
              itemBuilder: (context, index) {
                final chat = chatList[index];
                return ChatListTile(
                  onTap: () {
                    context.push(RoutesName.chatScreen, extra: chat);
                  },
                  image: chat['image']!,
                  name: chat['name']!,
                  lastMessage: chat['lastMessage']!,
                  unseenCount: chat['unseenCount']!,
                  lastMsgTime: chat['lastMsgTime']!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
