import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../utils/methods/open_ward.dart';
import '../../widgets/academics_widget.dart';
import '../../widgets/communication_card.dart';
import '../../widgets/dashboard_appbar.dart';
import '../../widgets/dashboard_school_update_card.dart';
import '../../widgets/edis_card.dart';

class SecureLoginDashBoard extends StatefulWidget {
  const SecureLoginDashBoard({super.key});

  @override
  State<SecureLoginDashBoard> createState() => _SecureLoginDashBoardState();
}

class _SecureLoginDashBoardState extends State<SecureLoginDashBoard>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  late AnimationController _controller;
  late Animation<double> _attendanceAnimation;
  late Animation<double> _completionAnimation;

  List<Map<String, dynamic>> cardSchoolUpdate = [
    {"image": "assets/images/news.png", "name": "News", "count": "3"},
    {"image": "assets/images/event.png", "name": "Events", "count": "3"},
    {"image": "assets/images/bulletin.png", "name": "Bulletin", "count": "3"},
  ];

  List<Map<String, dynamic>> acadeMics = [
    {
      "image": "assets/images/assignment.png",
      "name": "Assignments",
      "count": "3",
    },
    {
      "image": "assets/images/attendance.png",
      "name": "Attendance",
      "count": "3",
    },
    {"image": "assets/images/fees.png", "name": "Fee", "count": "3"},
  ];
  List<Map<String, dynamic>> communication = [
    {"image": "assets/images/chat.png", "name": "Chat", "count": "3"},
    {"image": "assets/images/sms.png", "name": "SMS", "count": "3"},
  ];

  List<Map<String, dynamic>> edisData = [
    {"image": "assets/images/edu_news.png", "name": "Edu-News"},
    {"image": "assets/images/quotes.png", "name": "Quote"},
    {"image": "assets/images/thoughts.png", "name": "Thought"},
    {"image": "assets/images/city.png", "name": "City"},
    {"image": "assets/images/word.png", "name": "World"},
  ];
  final List<Map<String, dynamic>> students = [
    {'name': 'Rahul Sharma', 'class': '12-A'},
    {'name': 'Ananya Singh', 'class': '5-B'},
    {'name': 'Aarav Verma', 'class': '8-A'},
    {'name': 'Diya Patel', 'class': '4-C'},
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _attendanceAnimation = Tween<double>(
      begin: 0,
      end: 0.85,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _completionAnimation = Tween<double>(
      begin: 0,
      end: 0.70,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Start animation after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBarWidget(
        image: 'assets/images/ward_profile.png',
        grade: 'Grade-IX-A',
        name: 'Hi Danilla',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 135.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: SizedBox(
                  height: 55,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.horizontal,
                    itemCount: students.length + 1,
                    itemBuilder: (context, index) {
                      if (index == students.length) {
                        return GestureDetector(
                          onTap: () => openWardBottomSheet(context, students),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 10.0,
                              bottom: 10,
                            ),
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.iconsBgColor,
                                // gradient: AppColors.themeGradient,
                              ),
                              child: const Icon(
                                Icons.add,
                                size: 28,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        );
                      }

                      /// STUDENT ITEM
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Stack(
                          children: [
                            Container(
                              height: 45,
                              width: 45,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/images/ward_profile.png',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            if (selectedIndex == index)
                              Positioned(
                                right: 2,
                                top: 0,
                                child: Container(
                                  height: 15,
                                  width: 15,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.green,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    size: 10,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(width: 2),
                  ),
                ),
              ),

              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    margin: EdgeInsets.all(15),
                    padding: EdgeInsets.all(15),
                    width: size.width,
                    height: size.height * 0.16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.blueGrey,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return _buildAnimatedProgressBar(
                              label: "Attendance",
                              animation: _attendanceAnimation,
                              color: AppColors.progressBarColor,
                              size: size,
                              containerWidth: size.width * 0.38,
                            );
                          },
                        ),

                        SizedBox(height: 10),

                        // Animated Progress Bar 2
                        AnimatedBuilder(
                          animation: _controller,
                          builder: (context, child) {
                            return _buildAnimatedProgressBar(
                              label: "Fee",
                              animation: _completionAnimation,
                              color: AppColors.progressBarColor,
                              size: size,
                              containerWidth: size.width * 0.38,
                            );
                          },
                        ),
                        // SizedBox(height: 15),
                        // OverlappingAvatars(
                        //   imageUrls: [
                        //     "assets/images/profile_pic.png",
                        //     "assets/images/profile_pic.png",
                        //     "assets/images/profile_pic.png",
                        //     "assets/images/profile_pic.png",
                        //     "assets/images/profile_pic.png",
                        //     "assets/images/profile_pic.png",
                        //   ],
                        // ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 10,
                    bottom: 15,
                    child: Image.asset(
                      'assets/images/secure_login_dashboard-1.png',
                      height: 130,
                      width: 130,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(15.0),
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: 'School Updates',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: cardSchoolUpdate.map((item) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: SchoolUpdatesWidget(
                                onTap: () {
                                  if (item['name'] == 'Bulletin') {
                                    context.push(RoutesName.bulletinsView);
                                  } else if (item['name'] == 'News') {
                                    context.push(RoutesName.newsView);
                                  } else {
                                    context.push(RoutesName.eventView);
                                  }
                                },
                                image: item['image'],
                                name: item['name'],
                                count: item['count'],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Academics',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 35),
                      Row(
                        children: acadeMics.map((item) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: AcademicsWidget(
                                onTap: () {
                                  if (item['name'] == 'Fee') {
                                    context.push(
                                      RoutesName.feeScreen,
                                      extra: {'isBottomNav': false},
                                    );
                                  } else if (item['name'] == 'Assignments') {
                                    context.push(RoutesName.teachersAssignment);
                                  } else {
                                    context.push(RoutesName.attendanceView);
                                  }
                                },
                                image: item['image'],
                                name: item['name'],
                                count: item['count'],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Communication',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: communication.map((item) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: CommunicationCard(
                                onTap: () {
                                  if (item['name'] == 'Chat') {
                                    context.push(
                                      RoutesName.chatList,
                                      extra: {'isBottomNav': false},
                                    );
                                  } else {
                                    context.push(RoutesName.smsView);
                                  }
                                },
                                image: item['image'],
                                name: item['name'],
                                count: item['count'],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Edisapp Today',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: edisData.map((item) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: EdisCard(
                                onTap: () {
                                  if (item['name'] == 'Edu-News') {
                                    context.push(RoutesName.eduNewsView);
                                  } else if (item['name'] == 'Quote') {
                                    context.push(RoutesName.quotesView);
                                  } else if (item['name'] == 'Thought') {
                                    context.push(RoutesName.thoughtsView);
                                  }
                                },
                                image: item['image'],
                                name: item['name'],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 20),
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

  Widget _buildAnimatedProgressBar({
    required String label,
    required Animation<double> animation,
    required Color color,
    required Size size,
    required double containerWidth,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: containerWidth,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,

            children: [
              CustomText(
                text: label,

                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),

              Padding(
                padding: const EdgeInsets.only(top: 5.0),
                child: CustomText(
                  text: "${(animation.value * 100).round()}",

                  color: AppColors.textSecondaryProgress,
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 6),
        Stack(
          children: [
            // Background Bar
            Container(
              width: containerWidth,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            // Animated Progress Bar
            Container(
              width: containerWidth * animation.value,
              height: 8,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
