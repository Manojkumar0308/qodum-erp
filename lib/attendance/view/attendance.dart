import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/custom_button.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import 'package:quodum_school_erp/widgets/event_calender_widget.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/student_attendance_card.dart';
import '../../widgets/warning_dialogs.dart';

enum AttendanceStatus { select, present, absent, leave }

enum AttendanceValue { present, absent, leave }

class AddAttendanceView extends StatefulWidget {
  const AddAttendanceView({super.key});

  @override
  State<AddAttendanceView> createState() => _AddAttendanceViewState();
}

class _AddAttendanceViewState extends State<AddAttendanceView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List classes;

  final Map<String, dynamic> attendanceApiResponse = {
    "status": true,
    "data": {
      "teacherId": 11,
      "teacherName": "Mr. Rajesh Sharma",
      "classes": [
        {
          "classId": 1,
          "className": "9A",
          "subject": "Environmental Studies",
          "period": {
            "periodName": "Period 1",
            "startTime": "09:00 AM",
            "endTime": "09:45 AM",
            "duration": "45 mins",
          },
          "students": List.generate(10, (i) {
            return {
              "studentId": 100 + i,
              "name": "Student ${i + 1}",
              "rollNo": i + 1,
              "profileImage":
                  "https://api.dicebear.com/7.x/avataaars/svg?seed=user$i",
            };
          }),
        },
        {
          "classId": 2,
          "className": "9B",
          "subject": "Computer Fundamentals",
          "period": {
            "periodName": "Period 2",
            "startTime": "09:45 AM",
            "endTime": "10:30 AM",
            "duration": "45 mins",
          },
          "students": List.generate(10, (i) {
            return {
              "studentId": 200 + i,
              "name": "Student ${i + 11}",
              "rollNo": i + 1,
              "profileImage":
                  "https://api.dicebear.com/7.x/avataaars/svg?seed=user$i",
            };
          }),
        },
        {
          "classId": 3,
          "className": "9C",
          "subject": "Social Science",
          "period": {
            "periodName": "Period 3",
            "startTime": "10:30 AM",
            "endTime": "11:15 AM",
            "duration": "45 mins",
          },
          "students": List.generate(10, (i) {
            return {
              "studentId": 300 + i,
              "name": "Student ${i + 21}",
              "rollNo": i + 1,
              "profileImage":
                  "https://api.dicebear.com/7.x/avataaars/svg?seed=user$i",
            };
          }),
        },
      ],
    },
  };

  String? userType;

  @override
  void initState() {
    classes = attendanceApiResponse['data']['classes'];
    _tabController = TabController(length: classes.length, vsync: this);
    setState(() {
      userType = 'student';
    });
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
    return Scaffold(
      appBar: CustomAppBar(
        title: userType == 'student' ? 'Attendance' : 'Add Attendance',
        borderRadius: 0,
        height: 130,
      ),
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.themeGradient),
      ),
      bottomSheet: SafeArea(
        top: false,
        child: userType == 'student'
            ? AttendanceWidget()
            : AddAttendanceWidget(
                size: size,
                tabController: _tabController,
                classes: classes,
              ),
      ),
    );
  }
}

class AddAttendanceWidget extends StatelessWidget {
  const AddAttendanceWidget({
    super.key,
    required this.size,
    required TabController tabController,
    required this.classes,
  }) : _tabController = tabController;

  final Size size;
  final TabController _tabController;
  final List classes;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.8,
      width: size.width,
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              color: AppColors.tabBarBg,
            ),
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

              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(width: 2, color: AppColors.primaryColor),
                insets: EdgeInsets.symmetric(horizontal: 8),
              ),

              tabs: classes
                  .map<Tab>((cls) => Tab(text: cls['className']))
                  .toList(),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: classes.map<Widget>((cls) {
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cls['students'].length,
                  itemBuilder: (_, index) {
                    return StudentAttendanceCard(
                      student: cls['students'][index],
                      subject: cls['subject'],
                      period: cls['period'],
                    );
                  },
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 2),
            child: CustomButton(
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => WarningDialog(
                    title: "Confirm",
                    message: "Are you sure to submit this attendance",
                    cancelText: "Cancel",
                    confirmText: "Submit",
                    onCancel: () {
                      Navigator.pop(context);
                    },
                    onConfirm: () {
                      Navigator.pop(context);
                      // submit logic
                    },
                  ),
                );
              },
              gradient: AppColors.themeGradient,
              borderRadius: 5,
              child: CustomText(
                text: 'Mark Attendance',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.backgroundColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AttendanceWidget extends StatefulWidget {
  const AttendanceWidget({super.key});

  @override
  State<AttendanceWidget> createState() => _AttendanceWidgetState();
}

class _AttendanceWidgetState extends State<AttendanceWidget> {
  late DateTime currentMonth;
  late Map<DateTime, String> attendanceMap;

  final Map<String, dynamic> studentAttendanceApi = {
    "status": true,
    "message": "Attendance fetched successfully",
    "data": {
      "studentId": 501,
      "studentName": "Aarav Sharma",
      "class": "9C",
      "section": "C",
      "rollNo": 23,
      "academicYear": "2025-26",
      "attendanceSummary": {
        "totalWorkingDays": 96,
        "present": 88,
        "absent": 5,
        "leave": 3,
        "percentage": 91.7,
      },
      "attendanceRecords": [
        {
          "date": "2025-12-01",
          "status": "P",
          "subject": "Mathematics",
          "period": "Period 1",
        },
        {
          "date": "2025-12-02",
          "status": "P",
          "subject": "English",
          "period": "Period 2",
        },
        {
          "date": "2025-12-03",
          "status": "A",
          "subject": "Science",
          "period": "Period 3",
        },
        {
          "date": "2025-12-04",
          "status": "P",
          "subject": "Social Science",
          "period": "Period 1",
        },
        {
          "date": "2025-12-06",
          "status": "L",
          "subject": "Hindi",
          "period": "Period 2",
        },
        {
          "date": "2025-12-10",
          "status": "P",
          "subject": "Mathematics",
          "period": "Period 1",
        },
        {
          "date": "2025-12-12",
          "status": "P",
          "subject": "Computer",
          "period": "Period 3",
        },
        {
          "date": "2025-11-25",
          "status": "P",
          "subject": "Mathematics",
          "period": "Period 1",
        },
        {
          "date": "2025-11-10",
          "status": "P",
          "subject": "Computer",
          "period": "Period 3",
        },
      ],
    },
  };

  Map<DateTime, String> mapAttendanceByDate(List records) {
    final Map<DateTime, String> map = {};

    for (var r in records) {
      final d = DateTime.parse(r['date']);
      map[DateTime(d.year, d.month, d.day)] = r['status'];
    }
    return map;
  }

  Map<String, int> calculateMonthSummary(
    Map<DateTime, String> attendance,
    DateTime month,
  ) {
    int present = 0;
    int absent = 0;
    int leave = 0;

    attendance.forEach((date, status) {
      if (date.year == month.year && date.month == month.month) {
        if (status == 'P') present++;
        if (status == 'A') absent++;
        if (status == 'L') leave++;
      }
    });

    return {
      "present": present,
      "absent": absent,
      "leave": leave,
      "total": present + absent + leave,
    };
  }

  @override
  void initState() {
    super.initState();

    /// 🔹 Current month fix
    final now = DateTime.now();
    currentMonth = DateTime(now.year, now.month);

    /// 🔹 Attendance map
    attendanceMap = mapAttendanceByDate(
      studentAttendanceApi['data']['attendanceRecords'],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final monthSummary = calculateMonthSummary(attendanceMap, currentMonth);
    return Container(
      height: size.height * 0.8,
      width: size.width,

      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            SchoolEventCalendar(
              isAttenDance: true,
              events: attendanceMap.entries.map((e) {
                return {
                  "eventDate":
                      "${e.key.year}-${e.key.month.toString().padLeft(2, '0')}-${e.key.day.toString().padLeft(2, '0')}",
                  "status": e.value,
                };
              }).toList(),
              currentMonth: currentMonth,
              onMonthChanged: (month) {
                final now = DateTime.now();
                if (month.isAfter(DateTime(now.year, now.month))) return;

                setState(() {
                  currentMonth = month;
                });
              },
            ),
            const SizedBox(height: 16),

            attendanceSummaryCard(monthSummary),
          ],
        ),
      ),
    );
  }

  Widget attendanceSummaryCard(Map<String, int> summary) {
    final total = summary['total']!;
    final percent = total == 0
        ? 0
        : ((summary['present']! / total) * 100).round();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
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
          const Text(
            "Monthly Attendance Summary",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),

          /// COUNTS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _summaryItem("Present", summary['present']!, Colors.green),
              _summaryItem("Absent", summary['absent']!, Colors.red),
              _summaryItem("Leave", summary['leave']!, Colors.orange),
            ],
          ),

          const SizedBox(height: 14),

          /// PERCENTAGE BAR
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Attendance: $percent%",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: percent / 100,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade200,
                  color: percent >= 75 ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, int count, Color color) {
    return Column(
      children: [
        Text(
          "$count",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
