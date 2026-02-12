import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../widgets/assignment_submit_card.dart';

class SubmittedAssignment extends StatelessWidget {
  SubmittedAssignment({super.key});
  final List<Map<String, dynamic>> submittedAssignmentList = [
    {
      "subject": "ECONOMICS",
      "title": "Test Homework Demand & Supply",
      "description":
          "Explain the law of demand with suitable examples. Differentiate between demand and quantity demanded. Write short notes on factors affecting demand and support your answers with neat diagrams.",
      "assignedDate": "01 May, 2025",
      "submitDate": "08 May, 2025",
      "grade": "A",
      "attachments": ["demand_supply_notes.pdf", "economics_hw_answers.docx"],
    },
    {
      "subject": "HISTORY",
      "title": "World War II Assignment",
      "description":
          "Describe the major causes of World War II and explain the role of Axis and Allied powers. Mention the consequences of the war and write the answers in your own words with proper explanation.",
      "assignedDate": "03 May, 2025",
      "submitDate": "10 May, 2025",
      "grade": "B+",
      "attachments": ["ww2_causes.pdf", "ww2_summary.doc"],
    },
    {
      "subject": "SCIENCE",
      "title": "Chemical Reactions & Equations",
      "description":
          "Define chemical reactions with suitable examples and explain different types of chemical reactions. Balance the given chemical equations and write at least two real life examples for each type.",
      "assignedDate": "05 May, 2025",
      "submitDate": "12 May, 2025",
      "grade": "A+",
      "attachments": ["chemical_reactions.pdf", "balanced_equations.docx"],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.only(top: 25.0),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: submittedAssignmentList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: SubmittedAssignmentCard(
              size: size,
              title: submittedAssignmentList[index]['title'],
              desc: submittedAssignmentList[index]['description'],
              assDate: submittedAssignmentList[index]['assignedDate'],
              submitDate: submittedAssignmentList[index]['submitDate'],
              subject: submittedAssignmentList[index]['subject'],
              onTap: () {
                context.push(
                  RoutesName.viewStudentAssignment,
                  extra: submittedAssignmentList[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
