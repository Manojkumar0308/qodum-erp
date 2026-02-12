// chat_detail_screen.dart
import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';

class ChatDetailScreen extends StatelessWidget {
  final Map<String, dynamic> chatData;

  const ChatDetailScreen({super.key, required this.chatData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(
        title: chatData['name'],
        showBackButton: true,
        height: 75,
        isChat: true,
        leadingImage: ClipOval(
          child: Image.asset(chatData['image'], fit: BoxFit.cover),
        ),
        // optional if you want to show profile pic
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Sample messages
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.profileDivider,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text('Hello! How can I help you today?'),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.progressBarColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'I have a question regarding my admission.',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Message Input
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: TextStyle(fontSize: 13),
                      maxLines: null,
                      decoration: InputDecoration(

                        hintText: 'Type a message',
                        hintStyle: TextStyle(fontSize: 13,fontWeight: FontWeight.w400,color: Colors.grey.shade400),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.primaryColor,
                    child: const Icon(Icons.send, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
