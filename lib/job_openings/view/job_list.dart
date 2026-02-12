import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/job_list_card.dart';
import '../model/job_model.dart';

class JobListScreen extends StatefulWidget {
  const JobListScreen({super.key});

  @override
  State<JobListScreen> createState() => _JobListScreenState();
}

class _JobListScreenState extends State<JobListScreen> {
  List<JobModel> jobList = [
    JobModel(
      title: "Mathematics Teacher",
      classes: "Class 6-10",
      salary: "₹20,000 - ₹30,000",
      jobType: "Full-Time",
      postedAgo: "2 Days ago",
      lastDate: "28/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are looking for a passionate Mathematics Teacher capable of teaching concepts across Algebra, Geometry, and Arithmetic in an engaging and student-centered manner. The ideal candidate should be able to simplify complex topics, promote problem-solving skills, and maintain a disciplined classroom environment. Candidates with CBSE teaching experience will be preferred.",
      exp: '0-3',
      keyResponsibilities: [
        "Prepare structured lesson plans and worksheets",
        "Conduct interactive classroom sessions",
        "Track academic progress and maintain records",
        "Collaborate with subject teachers for syllabus planning",
        "Prepare students for periodic and annual exams",
      ],
      qualifications: [
        "Bachelor’s/Master’s degree in Mathematics",
        "B.Ed. with specialization in Mathematics",
        "Prior CBSE school teaching experience preferred",
        "Strong communication and problem-solving skills",
      ],
    ),

    JobModel(
      title: "Physics Teacher",
      classes: "Class 9-12",
      salary: "₹25,000 - ₹35,000",
      jobType: "Full-Time",
      postedAgo: "5 Days ago",
      lastDate: "30/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are hiring a Physics Teacher who can teach theoretical as well as practical concepts with clarity. The ideal candidate should be capable of conducting laboratory sessions, preparing study materials, and helping students develop scientific thinking. Prior CBSE or senior secondary teaching experience will be an advantage.",
      exp: '2-5',
      keyResponsibilities: [
        "Design lesson plans and laboratory activities",
        "Conduct engaging classroom and lab sessions",
        "Evaluate assignments and maintain academic records",
        "Guide students in physics projects and competitions",
        "Prepare students for board examinations",
      ],
      qualifications: [
        "Bachelor’s/Master’s in Physics",
        "B.Ed. or M.Ed. preferred",
        "Minimum 2 years of senior school teaching experience",
        "Strong understanding of CBSE Physics curriculum",
      ],
    ),

    JobModel(
      title: "Chemistry Lab Assistant",
      classes: "Lab Support",
      salary: "₹12,000 - ₹18,000",
      jobType: "Part-Time",
      postedAgo: "1 Day ago",
      lastDate: "27/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are seeking a Chemistry Lab Assistant who can support teachers in conducting practical experiments, managing chemicals, and ensuring a safe laboratory environment. The candidate should be familiar with lab equipment handling and safety protocols.",
      exp: '1-2',
      keyResponsibilities: [
        "Set up laboratory experiments and assist teachers",
        "Manage and store chemicals/equipment safely",
        "Ensure adherence to lab safety rules",
        "Maintain lab inventory",
        "Assist students during practical sessions",
      ],
      qualifications: [
        "Bachelor’s degree in Chemistry or related field",
        "Prior school or college lab experience preferred",
        "Knowledge of chemical safety and handling",
        "Basic understanding of laboratory equipment",
      ],
    ),

    JobModel(
      title: "Economics Teacher",
      classes: "Class 9, 11, 12",
      salary: "₹15,000 - ₹25,000",
      jobType: "Full-Time",
      postedAgo: "3 Days ago",
      lastDate: "25/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are looking for an enthusiastic Economics Teacher to teach Microeconomics, Macroeconomics, and Indian Economic Development. The ideal candidate should be able to simplify economic concepts and prepare students for board examinations with conceptual clarity.",
      exp: '0-1',
      keyResponsibilities: [
        "Prepare engaging lesson plans and assignments",
        "Conduct interactive classroom discussions",
        "Evaluate student performance regularly",
        "Coordinate with the Commerce and Humanities departments",
        "Guide students for CBSE board exams",
      ],
      qualifications: [
        "Bachelor’s/Master’s degree in Economics",
        "B.Ed. preferred",
        "Experience teaching Classes 11 & 12 is an advantage",
        "Strong understanding of CBSE Economics curriculum",
      ],
    ),

    JobModel(
      title: "Computer Science Faculty",
      classes: "Class 8-12",
      salary: "₹28,000 - ₹40,000",
      jobType: "Full-Time",
      postedAgo: "4 Days ago",
      lastDate: "29/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are looking for a Computer Science Faculty who can teach programming languages (Python/Java), manage computer labs, and guide students in project-based learning. The candidate must be updated with modern technologies and CBSE curriculum standards.",
      exp: '1-2',
      keyResponsibilities: [
        "Teach programming and IT concepts",
        "Guide students through hands-on coding activities",
        "Prepare notes, assignments and digital content",
        "Manage computer lab systems and safety",
        "Mentor students for Olympiads and competitions",
      ],
      qualifications: [
        "Master’s degree in Computer Science/IT",
        "B.Ed. or PGT qualification preferred",
        "Minimum 3 years teaching experience",
        "Strong knowledge of Python, Java, and DBMS",
      ],
    ),

    JobModel(
      title: "English Grammar Teacher",
      classes: "Class 5-10",
      salary: "₹18,000 - ₹28,000",
      jobType: "Full-Time",
      postedAgo: "6 Days ago",
      lastDate: "31/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are seeking a dedicated English Grammar Teacher who can teach grammar, literature, comprehension, and writing skills. The candidate should foster reading habits and help students communicate effectively.",
      exp: '2-3',
      keyResponsibilities: [
        "Teach grammar, reading, and writing modules",
        "Prepare lesson plans and creative assignments",
        "Conduct class activities to improve fluency",
        "Evaluate student progress and maintain records",
        "Assist students in competitions and speaking events",
      ],
      qualifications: [
        "Master’s degree in English",
        "B.Ed. with English specialization",
        "5+ years of teaching experience preferred",
        "Strong command over spoken and written English",
      ],
    ),

    JobModel(
      title: "Hindi Teacher",
      classes: "Class 1-8",
      salary: "₹15,000 - ₹22,000",
      jobType: "Full-Time",
      postedAgo: "1 Week ago",
      lastDate: "02/01/2026",
      image: "assets/images/job_opening.png",
      description:
          "We are hiring a Hindi Teacher capable of teaching grammar, literature, and creative writing using engaging techniques. The candidate should inspire young learners to develop strong language skills.",
      exp: '1-3',
      keyResponsibilities: [
        "Teach Hindi grammar and literature",
        "Prepare lesson plans and story-based activities",
        "Conduct written and oral assessments",
        "Maintain discipline and classroom management",
        "Assist in cultural and linguistic events",
      ],
      qualifications: [
        "Bachelor’s/Master’s degree in Hindi",
        "B.Ed. preferred",
        "Experience teaching primary & middle school",
        "Strong command over Hindi language and grammar",
      ],
    ),

    JobModel(
      title: "Biology Teacher",
      classes: "Class 9-12",
      salary: "₹22,000 - ₹32,000",
      jobType: "Full-Time",
      postedAgo: "3 Days ago",
      lastDate: "26/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We need a Biology Teacher who can teach Botany, Zoology, and Human Anatomy with practical clarity. The candidate should be capable of preparing lab manuals and guiding students in practical experiments.",
      exp: '2-4',
      keyResponsibilities: [
        "Prepare biology labs and demonstrations",
        "Conduct theory and practical sessions",
        "Monitor student progress and maintain files",
        "Coordinate with science faculty",
        "Assist students in board exam preparation",
      ],
      qualifications: [
        "Master’s degree in Biology/Life Sciences",
        "B.Ed. preferred",
        "Strong knowledge of CBSE Biology curriculum",
        "Experience conducting practical labs",
      ],
    ),

    JobModel(
      title: "Sports Coach",
      classes: "All Classes",
      salary: "₹10,000 - ₹18,000",
      jobType: "Contract",
      postedAgo: "8 Days ago",
      lastDate: "02/01/2026",
      image: "assets/images/job_opening.png",
      description:
          "We are looking for an energetic Sports Coach to train students in multiple indoor and outdoor sports. The candidate should focus on discipline, physical fitness, and team-building skills.",
      exp: '0-2',
      keyResponsibilities: [
        "Conduct daily sports training sessions",
        "Prepare students for inter-school competitions",
        "Maintain sports equipment and inventory",
        "Organize sports events and activities",
        "Ensure safety during sports activities",
      ],
      qualifications: [
        "Diploma/Bachelor’s in Physical Education (D.PEd/B.PEd)",
        "Experience in school coaching preferred",
        "Strong leadership and fitness skills",
        "Ability to train multiple sports categories",
      ],
    ),

    JobModel(
      title: "Art & Craft Teacher",
      classes: "Class 1-5",
      salary: "₹12,000 - ₹20,000",
      jobType: "Full-Time",
      postedAgo: "2 Days ago",
      lastDate: "28/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are seeking a creative Art & Craft Teacher to teach drawing, painting, craftwork, and assist with school event decorations. The ideal candidate should be able to encourage imagination in children.",
      exp: '1-2',
      keyResponsibilities: [
        "Teach drawing, coloring, and craft activities",
        "Prepare artwork displays and class materials",
        "Organize art competitions and exhibitions",
        "Guide students in creative expression",
        "Support school decoration for events",
      ],
      qualifications: [
        "Diploma or Degree in Fine Arts",
        "Experience teaching primary students preferred",
        "Strong drawing and craft skills",
        "Creative mindset and patience with young learners",
      ],
    ),

    JobModel(
      title: "Accountant",
      classes: "Admin",
      salary: "₹18,000 - ₹30,000",
      jobType: "Full-Time",
      postedAgo: "3 Days ago",
      lastDate: "01/01/2026",
      image: "assets/images/job_opening.png",
      description:
          "We are looking for a School Accountant to manage fee records, billing, expenses, and financial reports. The candidate should be detail-oriented with strong knowledge of accounting software.",
      exp: '1-3',
      keyResponsibilities: [
        "Maintain fee and expense records",
        "Prepare monthly financial summaries",
        "Manage invoices and billing cycles",
        "Coordinate with admin and management",
        "Handle cash transactions and receipts",
      ],
      qualifications: [
        "B.Com/M.Com or equivalent",
        "Experience working in school accounts preferred",
        "Knowledge of Tally/Excel/ERP",
        "Strong numerical and analytical skills",
      ],
    ),

    JobModel(
      title: "School Counselor",
      classes: "All Classes",
      salary: "₹20,000 - ₹35,000",
      jobType: "Full-Time",
      postedAgo: "4 Days ago",
      lastDate: "30/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are hiring a School Counselor who can provide mental, emotional, and academic guidance to students. The candidate should possess strong communication skills and a child-focused approach.",
      exp: '2-4',
      keyResponsibilities: [
        "Conduct counseling sessions with students",
        "Support emotional and behavioral development",
        "Guide students in academic planning",
        "Maintain confidential counseling records",
        "Organize workshops on well-being",
      ],
      qualifications: [
        "Master’s degree in Psychology/Counseling",
        "2+ years school counseling experience",
        "Excellent interpersonal and listening skills",
        "Ability to handle sensitive student concerns",
      ],
    ),

    JobModel(
      title: "Music Teacher",
      classes: "All Grades",
      salary: "₹14,000 - ₹22,000",
      jobType: "Full-Time",
      postedAgo: "7 Days ago",
      lastDate: "03/01/2026",
      image: "assets/images/job_opening.png",
      description:
          "We are looking for a Music Teacher skilled in vocal and instrumental training. The candidate should be able to prepare students for cultural programs and competitions.",
      exp: '5-7',
      keyResponsibilities: [
        "Teach vocal and instrumental music",
        "Prepare students for stage performances",
        "Organize music-related events",
        "Create practice modules and assignments",
        "Maintain musical instruments",
      ],
      qualifications: [
        "Degree/Diploma in Music",
        "Experience training students for events",
        "Knowledge of multiple instruments preferred",
        "Strong sense of rhythm and musicality",
      ],
    ),

    JobModel(
      title: "Librarian",
      classes: "Library",
      salary: "₹18,000 - ₹26,000",
      jobType: "Full-Time",
      postedAgo: "5 Days ago",
      lastDate: "29/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are seeking a Librarian to manage book records, maintain the library environment, and assist students with reading material selection. The candidate should be organized and student-friendly.",
      exp: '4-6',
      keyResponsibilities: [
        "Manage book catalog and issue/return system",
        "Maintain library discipline and silence",
        "Assist students in finding study materials",
        "Organize book fairs and reading programs",
        "Maintain digital and physical inventory",
      ],
      qualifications: [
        "Bachelor’s/Master’s in Library Science (B.Lib/M.Lib)",
        "4+ years of school library experience",
        "Good organizational and management skills",
        "Knowledge of library management software",
      ],
    ),

    JobModel(
      title: "Front Desk Receptionist",
      classes: "Admin",
      salary: "₹12,000 - ₹18,000",
      jobType: "Part-Time",
      postedAgo: "3 Days ago",
      lastDate: "27/12/2025",
      image: "assets/images/job_opening.png",
      description:
          "We are looking for a Front Desk Receptionist who can greet visitors, manage calls, and handle daily administrative tasks. The candidate should be polite, organized, and fluent in communication.",
      exp: '1-2',
      keyResponsibilities: [
        "Attend visitors and answer inquiries",
        "Manage phone calls and emails",
        "Maintain student/visitor records",
        "Assist the admin department in routine tasks",
        "Ensure a professional front-desk environment",
      ],
      qualifications: [
        "Bachelor's degree in any discipline",
        "Knowledge of MS Office",
        "Good communication and presentation skills",
        "Prior experience in school admin preferred",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: CustomAppBar(title: "Job Vacancies"),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: CustomText(
                text: 'Vacancies',
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 15),

            Expanded(
              child: SafeArea(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  physics: BouncingScrollPhysics(),
                  itemCount: jobList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: JobListCard(
                        job: jobList[index],
                        onTap: () {
                          context.push(
                            RoutesName.jobDetail,
                            extra: {'job': jobList[index]},
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
