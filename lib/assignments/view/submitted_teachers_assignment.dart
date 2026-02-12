import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';

import '../../widgets/submitted_assignment_teacher.dart';

class SubmittedTeachersAssignment extends StatefulWidget {
  final String selectedClass;
  const SubmittedTeachersAssignment({super.key, required this.selectedClass});

  @override
  State<SubmittedTeachersAssignment> createState() =>
      _SubmittedTeachersAssignmentState();
}

class _SubmittedTeachersAssignmentState
    extends State<SubmittedTeachersAssignment> {
  final List<Map<String, dynamic>> submittedAssignmentList = [
    {
      "name": "Roshni Singh",
      "subject": "ECONOMICS",
      "title": "Test Homework Demand & Supply",
      "description":
          "Explain the law of demand with suitable examples. Differentiate between demand and quantity demanded. Write short notes on factors affecting demand and support your answers with neat diagrams.",
      "assignedDate": "01 May, 2025",
      "submitDate": "08 May, 2025",
      "class": "9",
      "attachments": ["demand_supply_notes.pdf", "economics_hw_answers.docx"],
    },
    {
      "name": "Roshni Singh",
      "subject": "HISTORY",
      "title": "World War II Assignment",
      "description":
          "Describe the major causes of World War II and explain the role of Axis and Allied powers. Mention the consequences of the war and write the answers in your own words with proper explanation.",
      "assignedDate": "03 May, 2025",
      "submitDate": "10 May, 2025",
      "class": "5",
      "attachments": ["ww2_causes.pdf", "ww2_summary.doc"],
    },
    {
      "name": "Roshni Singh",
      "subject": "SCIENCE",
      "title": "Chemical Reactions & Equations",
      "description":
          "Define chemical reactions with suitable examples and explain different types of chemical reactions. Balance the given chemical equations and write at least two real life examples for each type.",
      "assignedDate": "05 May, 2025",
      "submitDate": "12 May, 2025",
      "class": "12",
      "attachments": ["chemical_reactions.pdf", "balanced_equations.docx"],
    },
  ];
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final filteredList = submittedAssignmentList
        .where((item) => item['class'] == widget.selectedClass)
        .toList();

    if (filteredList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/not_found.png', height: 200, width: 200),
            const SizedBox(height: 15),
            Text(
              'No assignments found',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                // color: AppColors.tabGreyTextColor,
              ),
            ),
          ],
        ),
      );
    }

    /// ✅ DATA LIST
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListView.builder(
        itemCount: filteredList.length,
        itemBuilder: (context, index) {
          final data = filteredList[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: SubmittedAssignmentTeacherCard(
              size: size,
              title: data['title'],
              desc: data['description'],
              assDate: data['assignedDate'],
              submitDate: data['submitDate'],
              subject: data['subject'],
              name: data['name'],
              onTap: () {
                context.push(RoutesName.allSubjectAssignment, extra: data);
              },
              onDelete: () {},
              onEdit: () {
                context.push(RoutesName.editAssignment, extra: data);
              },
            ),
          );
        },
      ),
    );
  }
}
