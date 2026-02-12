import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import 'submitted_teachers_assignment.dart';

class AssignmentTeacherWidget extends StatefulWidget {
  const AssignmentTeacherWidget({super.key});

  @override
  State<AssignmentTeacherWidget> createState() =>
      _AssignmentTeacherWidgetState();
}

class _AssignmentTeacherWidgetState extends State<AssignmentTeacherWidget>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> teacherClasses = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '12',
  ];

  @override
  void initState() {
    _tabController = TabController(length: teacherClasses.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      color: AppColors.backgroundColor,
      height: size.height,
      width: size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // SizedBox(height: 10),
          Container(
            color: AppColors.tabBarBg,
            width: size.width,
            height: 48,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,

              dividerColor: Colors.transparent,
              labelPadding: const EdgeInsets.symmetric(horizontal: 25),
              indicatorSize: TabBarIndicatorSize.tab,
              unselectedLabelColor: AppColors.tabGreyTextColor,
              labelStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.profilegreyText,
              ),

              /// 🔹 THIN UNDERLINE INDICATOR
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(width: 2, color: AppColors.primaryColor),
                insets: EdgeInsets.symmetric(horizontal: 8),
              ),

              tabs: teacherClasses.map((cls) => Tab(text: cls)).toList(),
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: teacherClasses.map((cls) {
                return Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SubmittedTeachersAssignment(selectedClass: cls),
                );
              }).toList(),
            ),
          ),

          // Expanded(
          //   child: TabBarView(
          //     controller: _tabController,
          //     children: [AddAssignmentTeacher(), SubmittedTeachersAssignment()],
          //   ),
          // ),
        ],
      ),
    );
  }
}
