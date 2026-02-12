import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/subject_assignment_card.dart';

class SubjectWiseAssignment extends StatefulWidget {
  const SubjectWiseAssignment({super.key});

  @override
  State<SubjectWiseAssignment> createState() => _SubjectWiseAssignmentState();
}

class _SubjectWiseAssignmentState extends State<SubjectWiseAssignment> {
  final List<Map<String, dynamic>> subjectAssignmentsList = [
    {
      "name": "Arnav Singh",
      "subject": "ECONOMICS",
      "roll": "11",
      "title": "Test Homework Demand & Supply",
      "description":
          "Explain the law of demand with suitable examples. Differentiate between demand and quantity demanded. Write short notes on factors affecting demand and support your answers with neat diagrams.",
      "assignedDate": "01 May, 2025",
      "submitDate": "08 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "attachments": ["demand_supply_notes.pdf", "economics_hw_answers.docx"],
    },
    {
      "name": "Roshni Singh",
      "subject": "ECONOMICS",
      "roll": "14",
      "title": "Test Homework Demand & Supply",
      "description":
          "Explain the law of demand with suitable examples. Differentiate between demand and quantity demanded. Write short notes on factors affecting demand and support your answers with neat diagrams.",
      "assignedDate": "01 May, 2025",
      "submitDate": "08 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "attachments": ["ww2_causes.pdf", "ww2_summary.doc"],
    },
    {
      "name": "Vishal Gupta",
      "subject": "ECONOMICS",
      "roll": "28",
      "title": "Test Homework Demand & Supply",
      "description":
          "Explain the law of demand with suitable examples. Differentiate between demand and quantity demanded. Write short notes on factors affecting demand and support your answers with neat diagrams.",
      "assignedDate": "01 May, 2025",
      "submitDate": "08 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "attachments": ["economics_assgn.pdf", "economics_assgn.docx"],
    },
    {
      "name": "Vaibhav Raj",
      "subject": "ECONOMICS",
      "roll": "31",
      "title": "Test Homework Demand & Supply",
      "description":
          "Explain the law of demand with suitable examples. Differentiate between demand and quantity demanded. Write short notes on factors affecting demand and support your answers with neat diagrams.",
      "assignedDate": "01 May, 2025",
      "submitDate": "08 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "attachments": ["vb_assignment.pdf", "balanced_vb.docx"],
    },
    {
      "name": "Vikas Singh",
      "subject": "ECONOMICS",
      "roll": "15",
      "title": "Test Homework Demand & Supply",
      "description":
          "Explain the law of demand with suitable examples. Differentiate between demand and quantity demanded. Write short notes on factors affecting demand and support your answers with neat diagrams.",
      "assignedDate": "01 May, 2025",
      "submitDate": "08 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "attachments": ["vikas_assign1.pdf", "vikas_assign1.docx"],
    },
  ];
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return SubjectAssignmentCard(
          size: size,
          title: subjectAssignmentsList[index]['title'],
          desc: subjectAssignmentsList[index]['description'],
          assDate: subjectAssignmentsList[index]['assignedDate'],
          rollNo: subjectAssignmentsList[index]['roll'],
          submitDate: subjectAssignmentsList[index]['submitDate'],
          subject: subjectAssignmentsList[index]['subject'],
          name: subjectAssignmentsList[index]['name'],
          onTap: () {
            context.push(
              RoutesName.detailSubjectAssignment,
              extra: subjectAssignmentsList[index],
            );
          },
          onMark: () {
            context.push(
              RoutesName.addGrade,
              extra: subjectAssignmentsList[index],
            );
          },
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 10);
      },
      itemCount: subjectAssignmentsList.length,
      shrinkWrap: true,
    );
  }
}

class SubjectWiseNotSubmittedAssignment extends StatefulWidget {
  const SubjectWiseNotSubmittedAssignment({super.key});

  @override
  State<SubjectWiseNotSubmittedAssignment> createState() =>
      _SubjectWiseNotSubmittedAssignmentState();
}

class _SubjectWiseNotSubmittedAssignmentState
    extends State<SubjectWiseNotSubmittedAssignment> {
  final List<Map<String, dynamic>> subjectAssignmentsListNotSubmit = [
    {
      "name": "Rohit Yadav",
      "subject": "ECONOMICS",
      "roll": "45",
      "title": "Test Homework Demand & Supply",
      "assignedDate": "01 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "status": "Pending",
    },
    {
      "name": "Ajit Verma",
      "subject": "ECONOMICS",
      "roll": "20",
      "title": "Test Homework Demand & Supply",
      "assignedDate": "01 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "status": "Pending",
    },
    {
      "name": "Smita Pathak",
      "subject": "ECONOMICS",
      "roll": "36",
      "title": "Test Homework Demand & Supply",
      "assignedDate": "01 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "status": "Pending",
    },
    {
      "name": "Virendra Singh",
      "subject": "ECONOMICS",
      "roll": "19",
      "title": "Test Homework Demand & Supply",
      "assignedDate": "01 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "status": "Pending",
    },
    {
      "name": "Kaushal Yadav",
      "subject": "ECONOMICS",
      "roll": "20",
      "title": "Test Homework Demand & Supply",
      "assignedDate": "01 May, 2025",
      "class": "5",
      "profile_url": "https://www.google.com",
      "status": "Pending",
    },
  ];
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      shrinkWrap: true,
      itemCount: subjectAssignmentsListNotSubmit.length,
      itemBuilder: (context, index) {
        final data = subjectAssignmentsListNotSubmit[index];
        return Container(
          width: size.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/ward_profile.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    /// TEXT AREA
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// TITLE + STATUS
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// TITLE + DATE
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: data['title'],
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    CustomText(
                                      text: 'Roll No: ${data['roll']}',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.profilegreyText,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          /// SUBJECT
                          CustomText(
                            text: data['name'],
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'ASSIGNED ON: ',
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          Expanded(
                            child: CustomText(
                              text: data['assignedDate'],
                              fontSize: 13,
                              color: AppColors.profilegreyText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 15),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 10,
                            width: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.red,
                            ),
                          ),
                          SizedBox(width: 5),
                          CustomText(
                            text: data['status'],
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 10);
      },
    );
  }
}
