import 'package:flutter/material.dart';
import 'package:quodum_school_erp/assignments/view/add_assignment_teacher.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import 'add_student_assignment.dart';
import 'assignment_student.dart';
import 'assignment_teacher.dart';

class TeacherAssignmentScreen extends StatefulWidget {
  const TeacherAssignmentScreen({super.key});

  @override
  State<TeacherAssignmentScreen> createState() =>
      _TeacherAssignmentScreenState();
}

class _TeacherAssignmentScreenState extends State<TeacherAssignmentScreen> {
  bool isActive = true;
  String? userType;
  bool isTeacher = false;

  @override
  void initState() {
    super.initState();

    setState(() {
      userType = 'student';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: userType == 'student'
          ? AppColors.backgroundColor
          : AppColors.tabBarBg,
      appBar: CustomAppBar(
        title: 'Assignment',
        showBackButton: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 25.0, right: 8),
            child: IconButton(
              onPressed: () {
                setState(() {
                  isTeacher = !isTeacher;
                });
              },
              icon: Icon(
                isTeacher ? Icons.close : Icons.add_circle_outline,
                color: AppColors.backgroundColor,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: _getBodyWidget(),

        //  userType == 'student'
        //     ? Padding(
        //         padding: const EdgeInsets.all(15.0),
        //         child: AssignmentStudentWidget(),
        //       )
        //     : isTeacher
        //     ? Padding(
        //         padding: const EdgeInsets.all(15.0),
        //         child: AddAssignmentTeacher(),
        //       )
        //     : AssignmentTeacherWidget(),
      ),
    );
  }

  Widget _getBodyWidget() {
    // Case 1: Student और isTeacher = false
    if (userType == 'student' && isTeacher == false) {
      return Padding(
        padding: const EdgeInsets.all(15.0),
        child: AssignmentStudentWidget(),
      );
    }
    // Case 2: Student और isTeacher = true
    else if (userType == 'student' && isTeacher == true) {
      return Padding(
        padding: const EdgeInsets.all(15.0),
        child: AddAssignmentWidget(), // Student के लिए add widget
      );
    }
    // Case 3: Teacher और isTeacher = true
    else if (userType == 'teacher' && isTeacher == true) {
      return Padding(
        padding: const EdgeInsets.all(15.0),
        child: AddAssignmentTeacher(),
      );
    }
    // Case 4: Teacher और isTeacher = false (default)
    else {
      return AssignmentTeacherWidget();
    }
  }
}
