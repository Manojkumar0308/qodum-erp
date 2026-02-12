import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../widgets/app_network_image.dart';
import '../../widgets/custom_appBar.dart';

class NewsView extends StatelessWidget {
  NewsView({super.key});

  final Map<String, dynamic> newsData = {
    "status": true,
    "message": "School news fetched successfully",
    "data": [
      {
        "id": 1,
        "isFeatured": true,
        "title": "Annual Science Fair 2026 Officially Announced",
        "description":
            "The school administration is pleased to announce that the Annual Science Fair 2026 will be organized in the second week of February. Students from grades 6 to 12 are invited to participate and showcase innovative science models, experiments, and research-based projects. Detailed guidelines regarding project themes, evaluation criteria, and submission deadlines will be shared with students through their respective class teachers. Parents are encouraged to support and motivate students for active participation.",
        "category": "School News",
        "time": "20 mins ago",
        "image": "https://images.unsplash.com/photo-1588072432836-e10032774350",
        "postedBy": "School Administration",
        "priority": "high",
      },
      {
        "id": 2,
        "isFeatured": false,
        "title": "Parent-Teacher Meeting Schedule Released",
        "description":
            "The school has released the schedule for the upcoming Parent-Teacher Meeting (PTM), which will be conducted next week for all classes. The meeting aims to discuss students’ academic progress, behavior, and overall development. Parents are requested to attend the meeting as per the time slots shared by the class teachers to ensure smooth coordination. Attendance of parents is considered important for effective communication and student growth.",
        "category": "Notice",
        "time": "45 mins ago",
        "image": "https://images.unsplash.com/photo-1600880292089-90a7e086ee0c",
        "postedBy": "Academic Department",
        "priority": "medium",
      },
      {
        "id": 3,
        "isFeatured": false,
        "title": "Educational Picnic Planned for Middle School Students",
        "description":
            "The school is organizing an educational picnic for students of grades 6 to 8 this Friday. The trip has been planned to provide students with experiential learning opportunities outside the classroom. Necessary consent forms have been shared with students, and parents are requested to submit the signed forms by tomorrow. Further details regarding departure time, safety measures, and items to carry will be communicated shortly.",
        "category": "Event",
        "time": "1 hour ago",
        "image": "https://images.unsplash.com/photo-1509062522246-3755977927d7",
        "postedBy": "Class Teachers",
        "priority": "low",
      },
      {
        "id": 4,
        "isFeatured": false,
        "title": "Final Examination Date Sheet Published",
        "description":
            "The final examination date sheet for the current academic session has been published by the Examination Cell. Students are advised to carefully review the schedule and prepare accordingly. Any discrepancies or concerns related to the examination timetable should be reported to the class teacher at the earliest. Students are also reminded to adhere to examination guidelines and maintain discipline during exams.",
        "category": "Examination",
        "time": "2 hours ago",
        "image": "https://images.unsplash.com/photo-1519452575417-564c1401ecc0",
        "postedBy": "Examination Cell",
        "priority": "high",
      },
      {
        "id": 5,
        "isFeatured": false,
        "title": "New Collection of Books Added to School Library",
        "description":
            "The school library has been enriched with a new collection of academic reference books, storybooks, and competitive exam preparation materials. Students are encouraged to visit the library and make use of the newly available resources to enhance their reading habits and academic performance. The library timing remains unchanged, and students are expected to follow library rules while issuing books.",
        "category": "Activity",
        "time": "3 hours ago",
        "image": "https://images.unsplash.com/photo-1524995997946-a1c2e315a42f",
        "postedBy": "Library Department",
        "priority": "low",
      },
      {
        "id": 6,
        "isFeatured": false,
        "title": "Sports Team Selection Trials to Begin Soon",
        "description":
            "The Sports Department has announced that selection trials for the school basketball and football teams will commence from next Monday. Interested students are requested to report to the sports ground in proper sports uniform. Selection will be based on physical fitness, skills, and overall performance. Selected students will represent the school in upcoming inter-school tournaments.",
        "category": "Sports",
        "time": "5 hours ago",
        "image": "https://images.unsplash.com/photo-1521412644187-c49fa049e84d",
        "postedBy": "Sports Department",
        "priority": "medium",
      },
      {
        "id": 7,
        "isFeatured": false,
        "title": "School Holiday Declared Due to Administrative Orders",
        "description":
            "This is to inform all students and parents that the school will remain closed tomorrow due to local administrative directives. Regular classes will resume from the next working day as per the usual timetable. Parents are requested to ensure students make productive use of the day at home and complete pending academic tasks.",
        "category": "Holiday",
        "time": "Yesterday",
        "image": "https://images.unsplash.com/photo-1503676260728-1c00da094a0b",
        "postedBy": "Principal Office",
        "priority": "high",
      },
      {
        "id": 8,
        "isFeatured": false,
        "title": "Annual Health Check-up Camp for Students",
        "description":
            "The school will be organizing an annual health check-up camp for all students on campus. Qualified medical professionals will conduct general health assessments, including vision, dental, and basic fitness check-ups. Parents will be informed if any follow-up medical attention is required. The initiative aims to ensure the overall well-being of students.",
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
    final List data = newsData['data'];
    return Scaffold(
      appBar: CustomAppBar(title: 'News', borderRadius: 0, height: 130),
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
                  data: newsData['data'][0],
                  onTap: () {
                    context.push(
                      RoutesName.bulletinsDetail,
                      extra: newsData['data'][0],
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
                            data: newsData['data'][index],
                            onTap: () {
                              context.push(
                                RoutesName.newsDetail,
                                extra: newsData['data'][index],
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
