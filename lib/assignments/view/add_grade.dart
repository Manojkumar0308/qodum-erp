import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../utils/app_colors.dart';

import '../../utils/methods/grade_dialog_method.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_grade_dialog.dart';
import '../../widgets/custom_textfield.dart';
import 'model/grade_model.dart';

class AddGradesScreen extends StatefulWidget {
  final Map<String, dynamic> assignmentData;
  const AddGradesScreen({super.key, required this.assignmentData});

  @override
  State<AddGradesScreen> createState() => _AddGradesScreenState();
}

class _AddGradesScreenState extends State<AddGradesScreen> {
  late QuillController _assignmentController;
  final FocusNode _assignmentFocusNode = FocusNode();
  final ScrollController _assignmentScrollController = ScrollController();
  List<PlatformFile> pickedFiles = [];
  bool isSubjectDropDown = false;
  bool isClassDropDown = false;
  bool isActive = true;
  String? userType;

  String? selectedSubject;
  String? selectedClass;

  TextEditingController subjectController = TextEditingController();
  TextEditingController classController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController assgnDateController = TextEditingController();
  TextEditingController subDateController = TextEditingController();
  TextEditingController attachController = TextEditingController();
  TextEditingController assignmentController = TextEditingController();
  TextEditingController gradeController = TextEditingController();
  TextEditingController feedBackController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController rollController = TextEditingController();
  final List<Map<String, String>> gradeListDummy = [
    {"grade": "A", "range": "100–93"},
    {"grade": "A-", "range": "92–90"},
    {"grade": "B+", "range": "89–87"},
    {"grade": "B", "range": "86–83"},
    {"grade": "B-", "range": "82–80"},
    {"grade": "C+", "range": "79–77"},
    {"grade": "C", "range": "76–73"},
    {"grade": "D", "range": "72–60"},
    {"grade": "F", "range": "Below 60"},
  ];

  List<GradeModel> gradeList = [];

  void updateAttachmentController() {
    attachController.text = pickedFiles.map((e) => e.name).join(', ');
  }

  @override
  void initState() {
    super.initState();
    gradeList = gradeListDummy
        .map(
          (e) => GradeModel(
            grade: e['grade'].toString(),
            range: e['range'].toString(),
          ),
        )
        .toList();

    _assignmentController = QuillController.basic();

    final data = widget.assignmentData;

    /// SUBJECT
    subjectController.text = data['subject'] ?? '';

    /// TITLE
    titleController.text = data['title'] ?? '';

    /// ASSIGNMENT DATE
    assgnDateController.text = data['assignedDate'] ?? '';

    /// SUBMIT DATE
    subDateController.text = data['submitDate'];

    ///NAME
    nameController.text = data['name'] ?? '';

    /// CLASS allotted
    classController.text = data['class'] ?? '';

    ///ROLL ALLOTED
    rollController.text = data['roll'] ?? '';

    /// DESCRIPTION
    if (data['description'] != null &&
        data['description'].toString().isNotEmpty) {
      assignmentController.text = widget.assignmentData['description'] ?? '';
    }

    /// ATTACHMENTS (names only – API style)
    if (data['attachments'] != null) {
      pickedFiles = (data['attachments'] as List)
          .map((fileName) => PlatformFile(name: fileName, size: 0))
          .toList();

      attachController.text = pickedFiles.map((e) => e.name).join(', ');
    }

    /// ACTIVE STATUS (default true)
    isActive = data['isActive'] ?? true;

    /// USER TYPE
    userType = 'student';
  }

  @override
  void dispose() {
    _assignmentController.dispose();
    _assignmentFocusNode.dispose();
    _assignmentScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Add Grade'),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),

                CustomText(
                  text: 'Name',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Name',
                  controller: nameController,
                  prefix: SvgPicture.asset(
                    'assets/images/fees_type.svg',
                    height: 15,
                  ),
                  color: AppColors.tabBarBg,
                  readOnly: true,
                ),

                SizedBox(height: 15),
                //Select Class
                CustomText(
                  text: 'Class',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Select Class',
                  controller: classController,
                  prefix: SvgPicture.asset(
                    'assets/images/fees_type.svg',
                    height: 15,
                  ),
                  color: AppColors.tabBarBg,
                  readOnly: true,
                ),

                SizedBox(height: 15),
                CustomText(
                  text: 'Roll No',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Roll No',
                  controller: rollController,
                  prefix: SvgPicture.asset(
                    'assets/images/fees_type.svg',
                    height: 15,
                  ),
                  color: AppColors.tabBarBg,
                  readOnly: true,
                ),

                SizedBox(height: 15),
                CustomText(
                  text: 'Subject',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Select Subject',
                  controller: subjectController,
                  prefix: SvgPicture.asset(
                    'assets/images/subject_svg.svg',
                    height: 15,
                  ),
                  color: AppColors.tabBarBg,
                  readOnly: true,
                ),
                SizedBox(height: 15),

                CustomText(
                  text: 'Title',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Type Title',
                  controller: titleController,
                  prefix: SvgPicture.asset(
                    'assets/images/title_svg.svg',
                    height: 15,
                  ),
                  color: AppColors.tabBarBg,
                ),
                SizedBox(height: 15),
                //Select Class
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'Assign on',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          const SizedBox(height: 8),
                          CustomTextField(
                            hintText: 'DD/MM/YYYY',
                            controller: assgnDateController,
                            prefix: SvgPicture.asset(
                              'assets/images/calender_svg.svg',
                              height: 15,
                            ),
                            color: AppColors.tabBarBg,
                            readOnly: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'To be submitted on',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          const SizedBox(height: 8),
                          CustomTextField(
                            hintText: 'DD/MM/YYYY',
                            controller: subDateController,
                            prefix: SvgPicture.asset(
                              'assets/images/calender_svg.svg',
                              height: 15,
                            ),
                            color: AppColors.tabBarBg,
                            readOnly: true,
                            // onTap: () => openAssignmentDatePickerDialog(
                            //   context,
                            //   subDateController,
                            //   false,
                            //   true,
                            // ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                //Select Class
                CustomText(
                  text: 'Attachment',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Upload',
                  controller: attachController,
                  prefix: SvgPicture.asset(
                    'assets/images/mi_attachment.svg',
                    height: 15,
                  ),
                  color: AppColors.tabBarBg,
                  readOnly: true,
                ),

                if (pickedFiles.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: List.generate(pickedFiles.length, (index) {
                        final file = pickedFiles[index];

                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.blueGrey,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 80,
                            maxWidth: 260,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              /// 📄 FILE ICON
                              const Icon(
                                Icons.insert_drive_file,
                                size: 16,
                                color: AppColors.backgroundColor,
                              ),
                              const SizedBox(width: 6),

                              /// FILE NAME
                              Flexible(
                                child: Text(
                                  file.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,

                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),

                SizedBox(height: 15),
                CustomText(
                  text: 'Description',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  controller: assignmentController,
                  vertical: 10,
                  color: AppColors.tabBarBg,
                  maxLines: null,
                  readOnly: true,
                ),

                SizedBox(height: 15),
                CustomText(
                  text: 'Grade',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  controller: gradeController,
                  readOnly: true,
                  color: AppColors.tabBarBg,
                  prefix: SvgPicture.asset(
                    'assets/images/subject_svg.svg',
                    height: 15,
                  ),
                  hintText: 'Select Grade',

                  suffix: IconButton(
                    icon: Icon(
                      Icons.chevron_right,
                      color: AppColors.profilegreyText,
                      size: 22,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => CustomGradeDialog(
                          title: 'Grade',
                          grades: gradeList,
                          selectedGrade: gradeController.text,
                          headerGradient: const LinearGradient(
                            colors: [Color(0xff3F5BD9), Color(0xff4FA8E5)],
                          ),
                          gradeColor: const Color(0xff3F5BD9),
                          rangeColor: Colors.grey,
                          onSelect: (grade) {
                            gradeController.text = grade.grade;
                          },
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 15),
                CustomText(
                  text: 'FeedBack',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                CustomTextField(
                  vertical: 5,
                  controller: feedBackController,

                  color: AppColors.tabBarBg,
                  prefix: SvgPicture.asset(
                    'assets/images/subject_svg.svg',
                    height: 15,
                  ),
                  hintText: 'Add Feedback',
                  maxLines: null,
                ),

                SizedBox(height: 30),
                CustomButton(
                  borderRadius: 5,
                  gradient: AppColors.themeGradient,
                  child: CustomText(
                    text: 'Submit',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.backgroundColor,
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
