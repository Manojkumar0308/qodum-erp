import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';
import 'package:quodum_school_erp/widgets/custom_button.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../routes/routes_name.dart';

class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key});

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    // Auto Slider Timer
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (currentIndex < 2) {
        currentIndex++;
      } else {
        currentIndex = 0; // Loop to start
      }
      _pageController.animateToPage(
        currentIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentIndex < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      print("Go to login or next screen");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(gradient: AppColors.themeGradient),
            child: SafeArea(
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.75),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            context.push(RoutesName.home);
                          },
                          child: CustomText(
                            text: 'Skip',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.backgroundColor,
                          ),
                        ),

                        CustomButton(
                          height: 35,
                          width: 90,
                          borderRadius: 5,
                          color: AppColors.backgroundColor,
                          onTap: nextPage,
                          child: CustomText(
                            text: currentIndex == 2 ? 'Done' : 'Next',
                            color: AppColors.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // PageView Slider
          Container(
            height: size.height * 0.75,
            width: size.width,
            decoration: BoxDecoration(
              color: AppColors.backgroundColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: PageView(
              controller: _pageController,
              onPageChanged: (value) {
                setState(() => currentIndex = value);
              },
              children: const [
                OnBoardTeachers(),
                OnBoardReportCard(),
                OnBoardAttendance(),
              ],
            ),
          ),

          // Dots Indicator
          Positioned(
            bottom: size.height * 0.32,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 6,
                  width: currentIndex == index ? 22 : 8,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? AppColors.primaryColor
                        : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnBoardTeachers extends StatelessWidget {
  const OnBoardTeachers({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Image.asset('assets/images/qodum_logo.png', height: 135, width: 135),
          SizedBox(height: 10),
          Image.asset(
            'assets/images/onboard_teachers.png',
            height: 260,
            width: 260,
          ),
          SizedBox(height: 10),
          CustomText(
            text: 'Teachers',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          SizedBox(height: 10),
          CustomText(
            text: 'School Teachers',
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}

class OnBoardReportCard extends StatelessWidget {
  const OnBoardReportCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Image.asset('assets/images/qodum_logo.png', height: 135, width: 135),
          SizedBox(height: 10),
          Image.asset(
            'assets/images/onboard_report_card.png',
            height: 240,
            width: 240,
          ),
          SizedBox(height: 25),
          CustomText(
            text: 'Report Card',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          SizedBox(height: 10),
          CustomText(
            text: 'Student’s Report Card',
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}

class OnBoardAttendance extends StatelessWidget {
  const OnBoardAttendance({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Image.asset('assets/images/qodum_logo.png', height: 135, width: 135),
          SizedBox(height: 10),
          Image.asset(
            'assets/images/onboard_attendance.png',
            height: 250,
            width: 250,
          ),
          SizedBox(height: 25),
          CustomText(
            text: 'Attendance',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          SizedBox(height: 10),
          CustomText(
            text: 'Student’s Monthly Attendance',
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
