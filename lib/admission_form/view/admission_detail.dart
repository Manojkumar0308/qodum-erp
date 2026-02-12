import 'dart:io';
import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import '../../utils/app_colors.dart';

class AdmissionDetailScreen extends StatelessWidget {
  final Map<String, dynamic> userDetails;

  const AdmissionDetailScreen({super.key, required this.userDetails});

  Widget _detailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: label,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          const SizedBox(height: 4),
          CustomText(
            text: value.isNotEmpty ? value : '-',
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileImage = userDetails['profileImage'] as String?;
    ImageProvider? imageProvider;

    if (profileImage != null && profileImage.isNotEmpty) {
      if (File(profileImage).existsSync()) {
        // If image is from camera/gallery
        imageProvider = FileImage(File(profileImage));
      } else {
        // If image is from assets
        imageProvider = AssetImage(profileImage);
      }
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'Admission Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: Column(
            children: [
              // Profile Picture
              Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[200],
                  backgroundImage: imageProvider,
                  child: imageProvider == null
                      ? Icon(Icons.person, size: 60, color: Colors.grey[400])
                      : null,
                ),
              ),
              const SizedBox(height: 20),

              // User Details Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _detailItem('Student Name', userDetails['name'] ?? ''),
                    _detailItem(
                      'Father\'s Name',
                      userDetails['fatherName'] ?? '',
                    ),
                    _detailItem(
                      'Mother\'s Name',
                      userDetails['motherName'] ?? '',
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _detailItem('Date of Birth', userDetails['dob'] ?? ''),
                        _detailItem('Gender', userDetails['gender'] ?? ''),
                      ],
                    ),
                    _detailItem(
                      'Permanent Address',
                      userDetails['permanentAddress'] ?? '',
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _detailItem(
                          'Contact Number',
                          userDetails['contactNumber'] ?? '',
                        ),
                        _detailItem(
                          'Alternate Contact',
                          userDetails['alternateContact'] ?? '',
                        ),
                      ],
                    ),
                    _detailItem('Session', userDetails['session'] ?? ''),
                    _detailItem('Class', userDetails['class'] ?? ''),
                    _detailItem(
                      'Father\'s Occupation',
                      userDetails['fatherOccupation'] ?? '',
                    ),
                    _detailItem(
                      'Mother\'s Occupation',
                      userDetails['motherOccupation'] ?? '',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
