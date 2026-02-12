import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../widgets/notice_card.dart';

class NoticeWidget extends StatelessWidget {
  NoticeWidget({super.key});
  final Map<String, dynamic> noticeData = {
    "status": true,
    "data": [
      {
        "id": "notice_001",
        "title": "Annual Day Function",
        "description":
            "Annual Day will be celebrated in the school auditorium. Students must be present on time.",
        "date": "15/12/2025",
        "time": "03:25 PM",
        "type": "Event",
        "icon": "notification",
        "isRead": false,
        "attachments": [
          {
            "fileName": "annual_day_schedule.pdf",
            "fileUrl": "https://school.com/notices/annual_day_schedule.pdf",
            "fileType": "pdf",
          },
        ],
      },
      {
        "id": "notice_002",
        "title": "Unit Test Schedule",
        "description":
            "Unit tests for all classes will begin from next Monday. Detailed schedule attached.",
        "date": "18/12/2025",
        "time": "10:00 AM",
        "type": "Exam",
        "icon": "assignment",
        "isRead": true,
        "attachments": [
          {
            "fileName": "unit_test_schedule.pdf",
            "fileUrl": "https://school.com/notices/unit_test_schedule.pdf",
            "fileType": "pdf",
          },
        ],
      },
      {
        "id": "notice_003",
        "title": "Winter Vacation",
        "description":
            "School will remain closed for winter vacation from 25th December to 5th January.",
        "date": "20/12/2025",
        "time": "09:30 AM",
        "type": "Holiday",
        "icon": "holiday",
        "isRead": false,
        "attachments": [],
      },
      {
        "id": "notice_004",
        "title": "Parent Teacher Meeting",
        "description":
            "PTM will be held for all classes. Parents are requested to attend.",
        "date": "22/12/2025",
        "time": "11:00 AM",
        "type": "Meeting",
        "icon": "group",
        "isRead": true,
        "attachments": [
          {
            "fileName": "ptm_schedule.pdf",
            "fileUrl": "https://school.com/notices/ptm_schedule.pdf",
            "fileType": "pdf",
          },
        ],
      },
      {
        "id": "notice_005",
        "title": "Sports Day Practice",
        "description":
            "Students participating in Sports Day must attend practice sessions regularly.",
        "date": "23/12/2025",
        "time": "08:00 AM",
        "type": "Sports",
        "icon": "sports",
        "isRead": false,
        "attachments": [],
      },
      {
        "id": "notice_006",
        "title": "Fee Submission Reminder",
        "description":
            "Kindly submit the pending school fees before the due date to avoid late fees.",
        "date": "24/12/2025",
        "time": "12:00 PM",
        "type": "Important",
        "icon": "warning",
        "isRead": true,
        "attachments": [
          {
            "fileName": "fee_structure.pdf",
            "fileUrl": "https://school.com/notices/fee_structure.pdf",
            "fileType": "pdf",
          },
        ],
      },
      {
        "id": "notice_007",
        "title": "Science Exhibition",
        "description":
            "Science exhibition will be organized for classes 6 to 10. Participation is encouraged.",
        "date": "26/12/2025",
        "time": "02:00 PM",
        "type": "Exhibition",
        "icon": "science",
        "isRead": false,
        "attachments": [
          {
            "fileName": "science_exhibition_rules.pdf",
            "fileUrl":
                "https://school.com/notices/science_exhibition_rules.pdf",
            "fileType": "pdf",
          },
        ],
      },
      {
        "id": "notice_008",
        "title": "Library Book Return",
        "description":
            "Students must return all library books before the winter vacation.",
        "date": "27/12/2025",
        "time": "01:00 PM",
        "type": "Reminder",
        "icon": "library",
        "isRead": true,
        "attachments": [],
      },
      {
        "id": "notice_009",
        "title": "Online Classes Update",
        "description":
            "Online classes will resume from next week. Timetable will be shared soon.",
        "date": "28/12/2025",
        "time": "09:00 AM",
        "type": "Update",
        "icon": "online",
        "isRead": false,
        "attachments": [
          {
            "fileName": "online_class_timetable.pdf",
            "fileUrl": "https://school.com/notices/online_class_timetable.pdf",
            "fileType": "pdf",
          },
        ],
      },
      {
        "id": "notice_010",
        "title": "Republic Day Celebration",
        "description":
            "Republic Day will be celebrated with flag hoisting and cultural programs.",
        "date": "05/01/2026",
        "time": "08:30 AM",
        "type": "Event",
        "icon": "flag",
        "isRead": false,
        "attachments": [
          {
            "fileName": "republic_day_program.pdf",
            "fileUrl": "https://school.com/notices/republic_day_program.pdf",
            "fileType": "pdf",
          },
        ],
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> data = noticeData['data'];
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListView.builder(
        itemCount: data.length,
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final notices = data[index];
          return NoticeCard(
            onTap: () {
              context.push(RoutesName.notificationDetailView, extra: notices);
            },
            title: notices['title'],
            desc: notices['description'],
            date: notices['date'],
            time: notices['time'],
            type: notices['type'],
            isNotice: true,
          );
        },
      ),
    );
  }
}
