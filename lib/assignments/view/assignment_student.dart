import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

import 'add_student_assignment.dart';
import 'assignment_not_submitted.dart';
import 'student_submitted_assignment.dart';

class AssignmentStudentWidget extends StatefulWidget {
  const AssignmentStudentWidget({super.key});

  @override
  State<AssignmentStudentWidget> createState() =>
      _AssignmentStudentWidgetState();
}

class _AssignmentStudentWidgetState extends State<AssignmentStudentWidget>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height,
      width: size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Container(
            width: size.width * 0.95,
            height: size.height * 0.055,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: AppColors.tabBarBg,
            ),
            child: TabBar(
              controller: _tabController,
              dividerColor: Colors.transparent,
              indicatorWeight: 0,
              labelPadding: EdgeInsets.zero,
              labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: AppColors.profilText,
              ),
              labelColor: AppColors.backgroundColor,
              unselectedLabelColor: AppColors.tabGreyTextColor,
              tabs: const [
                // Tab(text: "Add"),
                Tab(text: "Submitted"),
                Tab(text: "Not Submitted"),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // AddAssignmentWidget(),
                SubmittedAssignment(),
                NotSubmitted(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
