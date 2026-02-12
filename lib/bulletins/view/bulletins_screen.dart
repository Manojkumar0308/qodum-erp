import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/widgets/app_network_image.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';

class BulletinsScreen extends StatefulWidget {
  const BulletinsScreen({super.key});

  @override
  State<BulletinsScreen> createState() => _BulletinsScreenState();
}

class _BulletinsScreenState extends State<BulletinsScreen> {
  final Map<String, dynamic> bulletinData = {
    "status": true,
    "message": "Bulletins fetched successfully",
    "data": [
      {
        "id": 1,
        "isFeatured": true,
        "title": "Annual Science Fair Announced!",
        "description":
            "The annual science fair will be held next month. Students are encouraged to start preparing innovative projects.",
        "category": "Announcement",
        "time": "20 mins ago",
        "image": "https://images.unsplash.com/photo-1588072432836-e10032774350",
        "postedBy": "School Administration",
        "priority": "high",
      },
      {
        "id": 2,
        "isFeatured": false,
        "title": "Parent-Teacher Meeting Schedule",
        "description":
            "Parent-teacher meeting will be conducted next week. Attendance is mandatory.",
        "category": "Notice",
        "time": "45 mins ago",
        "image": "https://images.unsplash.com/photo-1600880292089-90a7e086ee0c",
        "postedBy": "Academic Department",
        "priority": "medium",
      },
      {
        "id": 3,
        "isFeatured": false,
        "title": "School Picnic on Friday",
        "description":
            "Students of grade 6–8 will go for an educational picnic this Friday.",
        "category": "Event",
        "time": "1 hour ago",
        "image": "https://images.unsplash.com/photo-1509062522246-3755977927d7",
        "postedBy": "Class Teachers",
        "priority": "low",
      },
      {
        "id": 4,
        "isFeatured": false,
        "title": "Final Exam Date Sheet Released",
        "description":
            "Final examination schedule has been released. Please check the exam section.",
        "category": "Examination",
        "time": "2 hours ago",
        "image": "https://images.unsplash.com/photo-1519452575417-564c1401ecc0",
        "postedBy": "Examination Cell",
        "priority": "high",
      },
      {
        "id": 5,
        "isFeatured": false,
        "title": "New Library Books Available",
        "description":
            "New academic and story books have arrived in the school library.",
        "category": "Activity",
        "time": "3 hours ago",
        "image": "https://images.unsplash.com/photo-1524995997946-a1c2e315a42f",
        "postedBy": "Library Department",
        "priority": "low",
      },
      {
        "id": 6,
        "isFeatured": false,
        "title": "Sports Team Tryouts",
        "description":
            "Basketball and football team tryouts will begin from next Monday.",
        "category": "Sports",
        "time": "5 hours ago",
        "image": "https://images.unsplash.com/photo-1521412644187-c49fa049e84d",
        "postedBy": "Sports Department",
        "priority": "medium",
      },
      {
        "id": 7,
        "isFeatured": false,
        "title": "Holiday Announcement",
        "description":
            "School will remain closed tomorrow due to local administrative orders.",
        "category": "Holiday",
        "time": "Yesterday",
        "image": "https://images.unsplash.com/photo-1503676260728-1c00da094a0b",
        "postedBy": "Principal Office",
        "priority": "high",
      },
      {
        "id": 8,
        "isFeatured": false,
        "title": "Health Check-up Camp",
        "description":
            "Annual health check-up camp will be organized for all students.",
        "category": "Wellness",
        "time": "Yesterday",
        "image": "https://images.unsplash.com/photo-1580281657527-47f249e8f2d2",
        "postedBy": "Medical Team",
        "priority": "medium",
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final List data = bulletinData['data'];
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Bulletin Board',
        borderRadius: 0,
        height: 130,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.themeGradient),
      ),
      bottomSheet: SafeArea(
        child: Container(
          height: size.height * 0.86,
          width: size.width,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: SafeArea(
            child: Column(
              children: [
                FeaturedBulletinCard(
                  data: bulletinData['data'][0],
                  onTap: () {
                    context.push(
                      RoutesName.bulletinsDetail,
                      extra: bulletinData['data'][0],
                    );
                  },
                ),
                SizedBox(height: 20),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 22.0),
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: data.length,
                      itemBuilder: (_, index) {
                        if (index == 0) {
                          return SizedBox.shrink();
                        } else {
                          return SmallBulletinCard(
                            data: bulletinData['data'][index],
                            onTap: () {
                              context.push(
                                RoutesName.bulletinsDetail,
                                extra: bulletinData['data'][index],
                              );
                            },
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
