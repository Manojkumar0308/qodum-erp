import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../widgets/notice_card.dart';

class CircularsWidget extends StatelessWidget {
  CircularsWidget({super.key});
  final Map<String, dynamic> circularData = {
    "status": true,
    "data": [
      {
        "id": "circular_001",
        "title": "Revised School Timings",
        "description":
            "School timings have been revised due to winter schedule. Please note the updated timings.",
        "circularNo": "CIR/2025/01",
        "issuedBy": "School Administration",
        "date": "12/12/2025",
        "time": "09:00 AM",
        "category": "General",
        "priority": "High",
        "isRead": false,
        "attachments": [
          {
            "fileName": "revised_timing.pdf",
            "fileUrl": "https://school.com/circulars/revised_timing.pdf",
          },
        ],
      },
      {
        "id": "circular_002",
        "title": "Fee Payment Guidelines",
        "description":
            "Updated guidelines for online and offline fee payment for the academic year.",
        "circularNo": "CIR/2025/02",
        "issuedBy": "Accounts Department",
        "date": "14/12/2025",
        "time": "11:30 AM",
        "category": "Finance",
        "priority": "Medium",
        "isRead": true,
        "attachments": [],
      },
      {
        "id": "circular_003",
        "title": "Uniform Policy Update",
        "description":
            "Changes have been made to the winter uniform policy for students.",
        "circularNo": "CIR/2025/03",
        "issuedBy": "Discipline Committee",
        "date": "16/12/2025",
        "time": "10:15 AM",
        "category": "Discipline",
        "priority": "High",
        "isRead": false,
        "attachments": [
          {
            "fileName": "uniform_policy.pdf",
            "fileUrl": "https://school.com/circulars/uniform_policy.pdf",
          },
        ],
      },
      {
        "id": "circular_004",
        "title": "Safety & Security Instructions",
        "description":
            "Parents and students are requested to follow updated safety guidelines.",
        "circularNo": "CIR/2025/04",
        "issuedBy": "Principal Office",
        "date": "18/12/2025",
        "time": "01:00 PM",
        "category": "Safety",
        "priority": "High",
        "isRead": false,
        "attachments": [],
      },
      {
        "id": "circular_005",
        "title": "Exam Conduct Instructions",
        "description":
            "Important instructions regarding conduct during examinations.",
        "circularNo": "CIR/2025/05",
        "issuedBy": "Examination Cell",
        "date": "20/12/2025",
        "time": "09:45 AM",
        "category": "Examination",
        "priority": "High",
        "isRead": true,
        "attachments": [],
      },
      {
        "id": "circular_006",
        "title": "Transport Facility Update",
        "description": "Changes in school transport routes and pickup timings.",
        "circularNo": "CIR/2025/06",
        "issuedBy": "Transport Department",
        "date": "21/12/2025",
        "time": "12:20 PM",
        "category": "Transport",
        "priority": "Medium",
        "isRead": false,
        "attachments": [
          {
            "fileName": "bus_routes.pdf",
            "fileUrl": "https://school.com/circulars/bus_routes.pdf",
          },
        ],
      },
      {
        "id": "circular_007",
        "title": "Holiday Homework Instructions",
        "description": "Guidelines for holiday homework submission.",
        "circularNo": "CIR/2025/07",
        "issuedBy": "Academic Office",
        "date": "23/12/2025",
        "time": "10:00 AM",
        "category": "Academics",
        "priority": "Low",
        "isRead": true,
        "attachments": [],
      },
      {
        "id": "circular_008",
        "title": "Library Rules & Regulations",
        "description": "Updated rules regarding library usage for students.",
        "circularNo": "CIR/2025/08",
        "issuedBy": "Library Department",
        "date": "24/12/2025",
        "time": "02:30 PM",
        "category": "Library",
        "priority": "Low",
        "isRead": false,
        "attachments": [],
      },
      {
        "id": "circular_009",
        "title": "Medical Advisory",
        "description": "Advisory for students regarding seasonal illnesses.",
        "circularNo": "CIR/2025/09",
        "issuedBy": "School Medical Officer",
        "date": "26/12/2025",
        "time": "09:15 AM",
        "category": "Health",
        "priority": "Medium",
        "isRead": false,
        "attachments": [],
      },
      {
        "id": "circular_010",
        "title": "Digital Learning Guidelines",
        "description":
            "Guidelines for online classes and digital learning platforms.",
        "circularNo": "CIR/2025/10",
        "issuedBy": "IT Department",
        "date": "28/12/2025",
        "time": "11:45 AM",
        "category": "IT",
        "priority": "Medium",
        "isRead": true,
        "attachments": [
          {
            "fileName": "digital_learning.pdf",
            "fileUrl": "https://school.com/circulars/digital_learning.pdf",
          },
        ],
      },
    ],
  };
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> data = circularData['data'];
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListView.builder(
        itemCount: data.length,
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final circular = data[index];
          return NoticeCard(
            onTap: () {
              context.push(RoutesName.notificationDetailView, extra: circular);
            },
            title: circular['title'],
            desc: circular['description'],
            date: circular['date'],
            time: circular['time'],
            type: circular['category'],
            isNotice: false,
          );
        },
      ),
    );
  }
}
