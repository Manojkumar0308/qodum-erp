import 'package:flutter/material.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';

import 'subject_wise_assignment_view.dart';

class AllStudentsAssignments extends StatefulWidget {
  final Map<String, dynamic> assignMentData;
  const AllStudentsAssignments({super.key, required this.assignMentData});

  @override
  State<AllStudentsAssignments> createState() => _AllStudentsAssignmentsState();
}

class _AllStudentsAssignmentsState extends State<AllStudentsAssignments>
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
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Assignment'),
      body: Column(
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
                Tab(text: "Submitted"),
                Tab(text: "Not Submitted"),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SubjectWiseAssignment(),
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SubjectWiseNotSubmittedAssignment(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
