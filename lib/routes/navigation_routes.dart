import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/admission_exam_result/view/admission_exam_result.dart';
import 'package:quodum_school_erp/admission_form/view/admission_detail.dart';
import 'package:quodum_school_erp/admission_procedure/view/admission_procedure.dart';
import 'package:quodum_school_erp/admit_card/view/admit_card_screen.dart';
import 'package:quodum_school_erp/assignments/view/add_grade.dart';
import 'package:quodum_school_erp/assignments/view/all_students_assignment.dart';
import 'package:quodum_school_erp/assignments/view/assignment.dart';
import 'package:quodum_school_erp/assignments/view/edit_assignments.dart';
import 'package:quodum_school_erp/assignments/view/view_assignment_student.dart';
import 'package:quodum_school_erp/bottom_nav/view/bottom_nav.dart';
import 'package:quodum_school_erp/bulletins/view/bulletins_detail.dart';
import 'package:quodum_school_erp/bulletins/view/bulletins_screen.dart';
import 'package:quodum_school_erp/bus_stoppage/view/bus_stoppage.dart';
import 'package:quodum_school_erp/dashboard/view/dashboard.dart';
import 'package:quodum_school_erp/dashboard/view/secure_login_dashboard.dart';
import 'package:quodum_school_erp/edu-news/view/edu_news.dart';
import 'package:quodum_school_erp/edu-news/view/edu_news_detail.dart';
import 'package:quodum_school_erp/events/view/event_detail.dart';
import 'package:quodum_school_erp/events/view/event_view.dart';
import 'package:quodum_school_erp/fee/view/fee.dart';
import 'package:quodum_school_erp/fee/view/payment_detail.dart';
import 'package:quodum_school_erp/find_school/view/find_school.dart';
import 'package:quodum_school_erp/home/view/home_screen.dart';
import 'package:quodum_school_erp/job_openings/view/job_detail.dart';
import 'package:quodum_school_erp/job_openings/view/job_list.dart';
import 'package:quodum_school_erp/message/view/chat_screen.dart';
import 'package:quodum_school_erp/message/view/message_screen.dart';
import 'package:quodum_school_erp/new_admission/view/new_admission_registration.dart';
import 'package:quodum_school_erp/news/view/news_view.dart';
import 'package:quodum_school_erp/notifications/view/notification_data_detail.dart';
import 'package:quodum_school_erp/on_board/view/on_board_screen.dart';
import 'package:quodum_school_erp/otp_authentication/view/otp_authentication.dart';
import 'package:quodum_school_erp/quotes/view/quotes.dart';
import 'package:quodum_school_erp/school_code/view/school_code_screen.dart';
import 'package:quodum_school_erp/signup/view/signup_screen.dart';
import 'package:quodum_school_erp/sms/view/sms_view.dart';
import 'package:quodum_school_erp/thoughts/view/daily_thoughts.dart';
import 'package:quodum_school_erp/track_application/view/application_status.dart';
import 'package:quodum_school_erp/track_application/view/track_application.dart';
import 'package:quodum_school_erp/user_registration/view/login_form.dart';
import 'package:quodum_school_erp/user_registration/view/signup_form.dart';
import 'package:quodum_school_erp/user_registration/view/user_registration.dart';

import '../admission_form/view/admission_form.dart';
import '../assignments/view/subject_assignment_detail.dart';
import '../attendance/view/attendance.dart';
import '../job_openings/model/job_model.dart';
import '../news/view/news_detail.dart';
import '../splash/view/splash_screen.dart';
import 'routes_name.dart';

class AppRoutes {
  static final routes = <GoRoute>[
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => SplashScreen(),
    ),

    //OnBoard screen
    GoRoute(
      path: RoutesName.onBoard,
      name: RoutesName.onBoard,
      pageBuilder: (context, state) =>
          _slideRightToLeft(child: OnBoardScreen()),
    ),

    GoRoute(
      path: RoutesName.home,
      name: RoutesName.home,
      pageBuilder: (context, state) => _slideRightToLeft(child: HomeScreen()),
    ),

    GoRoute(
      path: RoutesName.schoolCodePage,
      name: RoutesName.schoolCodePage,
      pageBuilder: (context, state) {
        final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(
          child: SchoolCodeScreen(
            selectedIndex: extraData?['selectedIndex'], // pass value
          ),
        );
      },
    ),

    GoRoute(
      path: RoutesName.signUp,
      name: RoutesName.signUp,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: SignupScreen());
      },
    ),

    GoRoute(
      path: RoutesName.login,
      name: RoutesName.login,
      pageBuilder: (context, state) {
        final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(
          child: LoginScreen(screenName: extraData?['screenName']),
        );
      },
    ),

    GoRoute(
      path: RoutesName.loginForm,
      name: RoutesName.loginForm,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: LoginForm());
      },
    ),
    GoRoute(
      path: RoutesName.signUpForm,
      name: RoutesName.signUpForm,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: SignUpForm());
      },
    ),

    GoRoute(
      path: RoutesName.otpScreen,
      name: RoutesName.otpScreen,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: OtpAuthenticationScreen());
      },
    ),

    GoRoute(
      path: RoutesName.dashBoard,
      name: RoutesName.dashBoard,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: DashBoardScreen());
      },
    ),

    GoRoute(
      path: RoutesName.secureLoginDashBoard,
      name: RoutesName.secureLoginDashBoard,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: SecureLoginDashBoard());
      },
    ),

    GoRoute(
      path: RoutesName.newAdmissionRegister,
      name: RoutesName.newAdmissionRegister,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: NewAdmissionRegisterScreen());
      },
    ),
    GoRoute(
      path: RoutesName.trackApplication,
      name: RoutesName.trackApplication,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: TrackApplicationScreen());
      },
    ),
    GoRoute(
      path: RoutesName.bottomNav,
      name: RoutesName.bottomNav,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: BottomNavScreen());
      },
    ),

    GoRoute(
      path: RoutesName.busStoppage,
      name: RoutesName.busStoppage,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: BusRouteScreen());
      },
    ),

    GoRoute(
      path: RoutesName.admitCardScreen,
      name: RoutesName.admitCardScreen,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: AdmitCardScreen());
      },
    ),

    GoRoute(
      path: RoutesName.jobList,
      name: RoutesName.jobList,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: JobListScreen());
      },
    ),

    GoRoute(
      path: RoutesName.jobDetail,
      name: RoutesName.jobDetail,
      pageBuilder: (context, state) {
        final extraData = state.extra as Map<String, dynamic>?; // get map

        final jobModel = extraData?['job'] as JobModel;

        return _slideRightToLeft(
          child: JobDetail(jobModel: jobModel), // 👈 PASS HERE
        );
      },
    ),

    GoRoute(
      path: RoutesName.newRegistration,
      name: RoutesName.newRegistration,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: AdmissionForm());
      },
    ),
    GoRoute(
      path: RoutesName.admsnProcedure,
      name: RoutesName.admsnProcedure,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: AdmissionProcedureScreen());
      },
    ),
    GoRoute(
      path: RoutesName.applicationStatus,
      name: RoutesName.applicationStatus,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: ApplicationStatus());
      },
    ),
    GoRoute(
      path: RoutesName.admissionResult,
      name: RoutesName.admissionResult,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: AdmissionExamResult());
      },
    ),

    GoRoute(
      path: RoutesName.findSchool,
      name: RoutesName.findSchool,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: FindSchoolScreen());
      },
    ),
    GoRoute(
      path: RoutesName.feeScreen,
      name: RoutesName.feeScreen,
      pageBuilder: (context, state) {
        final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(
          child: FeesScreen(isBottomNav: extraData?['isBottomNav']),
        );
      },
    ),
    GoRoute(
      path: RoutesName.chatList,
      name: RoutesName.chatList,
      pageBuilder: (context, state) {
        final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(
          child: MessageScreen(isBottomNav: extraData?['isBottomNav']),
        );
      },
    ),
    GoRoute(
      path: RoutesName.payDetail,
      name: RoutesName.payDetail,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: PaymentDetailWidget());
      },
    ),
    GoRoute(
      path: RoutesName.teachersAssignment,
      name: RoutesName.teachersAssignment,
      pageBuilder: (context, state) {
        // final extraData = state.extra as Map<String, dynamic>?; // get map

        return _slideRightToLeft(child: TeacherAssignmentScreen());
      },
    ),
    GoRoute(
      path: RoutesName.viewStudentAssignment,
      name: RoutesName.viewStudentAssignment,
      pageBuilder: (context, state) {
        final assignmentData = state.extra as Map<String, dynamic>;

        return _slideRightToLeft(
          child: ViewAssignmentStudent(assignmentData: assignmentData),
        );
      },
    ),

    GoRoute(
      path: RoutesName.addGrade,
      name: RoutesName.addGrade,
      pageBuilder: (context, state) {
        final assignmentData = state.extra as Map<String, dynamic>;

        return _slideRightToLeft(
          child: AddGradesScreen(assignmentData: assignmentData),
        );
      },
    ),
    GoRoute(
      path: RoutesName.editAssignment,
      name: RoutesName.editAssignment,
      pageBuilder: (context, state) {
        final assignmentData = state.extra as Map<String, dynamic>;

        return _slideRightToLeft(
          child: EditAssignments(assignmentData: assignmentData),
        );
      },
    ),

    GoRoute(
      path: RoutesName.allSubjectAssignment,
      name: RoutesName.allSubjectAssignment,
      pageBuilder: (context, state) {
        final assignmentData = state.extra as Map<String, dynamic>;

        return _slideRightToLeft(
          child: AllStudentsAssignments(assignMentData: assignmentData),
        );
      },
    ),
    GoRoute(
      path: RoutesName.detailSubjectAssignment,
      name: RoutesName.detailSubjectAssignment,
      pageBuilder: (context, state) {
        final assignmentData = state.extra as Map<String, dynamic>;

        return _slideRightToLeft(
          child: SubjectAssignMentDetail(subjectAssignmentData: assignmentData),
        );
      },
    ),

    GoRoute(
      path: RoutesName.notificationDetailView,
      name: RoutesName.notificationDetailView,
      pageBuilder: (context, state) {
        final notificationData = state.extra as Map<String, dynamic>;

        return _slideRightToLeft(
          child: NotificationDetailData(notificationData: notificationData),
        );
      },
    ),

    GoRoute(
      path: RoutesName.bulletinsView,
      name: RoutesName.bulletinsView,
      pageBuilder: (context, state) {
        // final bulletinsData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: BulletinsScreen());
      },
    ),

    GoRoute(
      path: RoutesName.bulletinsDetail,
      name: RoutesName.bulletinsDetail,
      pageBuilder: (context, state) {
        final bulletinsData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(
          child: BulletinsDetail(bulletinDetail: bulletinsData ?? {}),
        );
      },
    ),
    GoRoute(
      path: RoutesName.newsView,
      name: RoutesName.newsView,
      pageBuilder: (context, state) {
        // final bulletinsData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: NewsView());
      },
    ),
    GoRoute(
      path: RoutesName.newsDetail,
      name: RoutesName.newsDetail,
      pageBuilder: (context, state) {
        final newsData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: NewsDetail(newsDetail: newsData ?? {}));
      },
    ),

    GoRoute(
      path: RoutesName.eventView,
      name: RoutesName.eventView,
      pageBuilder: (context, state) {
        // final bulletinsData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: EventView());
      },
    ),
    GoRoute(
      path: RoutesName.eventDetail,
      name: RoutesName.eventDetail,
      pageBuilder: (context, state) {
        final eventData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(
          child: EventDetail(eventDetail: eventData ?? {}),
        );
      },
    ),

    GoRoute(
      path: RoutesName.attendanceView,
      name: RoutesName.attendanceView,
      pageBuilder: (context, state) {
        // final bulletinsData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: AddAttendanceView());
      },
    ),
    GoRoute(
      path: RoutesName.admissionDetail,
      name: RoutesName.admissionDetail,
      pageBuilder: (context, state) {
        final admsnData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(
          child: AdmissionDetailScreen(userDetails: admsnData ?? {}),
        );
      },
    ),
    GoRoute(
      path: RoutesName.smsView,
      name: RoutesName.smsView,
      pageBuilder: (context, state) {
        // final admsnData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: SmsView());
      },
    ),
    GoRoute(
      path: RoutesName.eduNewsView,
      name: RoutesName.eduNewsView,
      pageBuilder: (context, state) {
        // final admsnData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: EduNewsView());
      },
    ),
    GoRoute(
      path: RoutesName.eduDetail,
      name: RoutesName.eduDetail,
      pageBuilder: (context, state) {
        final eduData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(
          child: EduNewsDetail(eduDetailData: eduData ?? {}),
        );
      },
    ),
    GoRoute(
      path: RoutesName.quotesView,
      name: RoutesName.quotesView,
      pageBuilder: (context, state) {
        // final eduData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: QuotesView());
      },
    ),
    GoRoute(
      path: RoutesName.thoughtsView,
      name: RoutesName.thoughtsView,
      pageBuilder: (context, state) {
        // final eduData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: ThoughtsView());
      },
    ),
    GoRoute(
      path: RoutesName.chatScreen,
      name: RoutesName.chatScreen,
      pageBuilder: (context, state) {
        final chatData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(
          child: ChatDetailScreen(chatData: chatData ?? {}),
        );
      },
    ),
  ];
  static CustomTransitionPage _slideRightToLeft({required Widget child}) {
    return CustomTransitionPage(
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Right → Left
        const end = Offset.zero;
        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: Curves.easeOutCubic));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
