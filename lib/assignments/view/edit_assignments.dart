import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';

import '../../utils/app_colors.dart';
import '../../utils/methods/calender_dialog.dart';
import '../../utils/methods/file_pick_method.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';

class EditAssignments extends StatefulWidget {
  final Map<String, dynamic> assignmentData;
  const EditAssignments({super.key, required this.assignmentData});

  @override
  State<EditAssignments> createState() => _EditAssignmentsState();
}

class _EditAssignmentsState extends State<EditAssignments> {
  late QuillController _assignmentController;
  final FocusNode _assignmentFocusNode = FocusNode();
  final ScrollController _assignmentScrollController = ScrollController();
  List<PlatformFile> pickedFiles = [];
  bool isSubjectDropDown = false;
  bool isClassDropDown = false;
  bool isActive = true;
  String? userType;
  final List<String> subjects = [
    'Maths',
    'Science',
    'English',
    'Hindi',
    'Computer',
  ];

  final List<String> classes = [
    'Class 1',
    'Class 2',
    'Class 3',
    'Class 4',
    'Class 5',
    'Class 6',
    'Class 7',
    'Class 8',
    'Class 9',
    'Class 10',
    'Class 11',
    'Class 12',
    'Class LKG',
    'Class UKG',
    'Class Nursery',
  ];
  String? selectedSubject;
  String? selectedClass;

  TextEditingController subjectController = TextEditingController();
  TextEditingController classController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController assgnDateController = TextEditingController();
  TextEditingController subDateController = TextEditingController();
  TextEditingController attachController = TextEditingController();
  TextEditingController assignmentController = TextEditingController();

  //methods
  void _toggleSubjectDropDown() {
    setState(() {
      isSubjectDropDown = !isSubjectDropDown;
      isClassDropDown = false;
    });
  }

  void _toggleClassDropDown() {
    setState(() {
      isClassDropDown = !isClassDropDown;
      isSubjectDropDown = false;
    });
  }

  void _mergeValues() {
    if (selectedSubject != null && selectedClass != null) {
      subjectController.text = '${selectedSubject!} - ${selectedClass!}';
    }
  }

  void updateAttachmentController() {
    attachController.text = pickedFiles.map((e) => e.name).join(', ');
  }

  @override
  void initState() {
    super.initState();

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

    /// CLASS allotted
    classController.text = data['class'] ?? '';

    /// DESCRIPTION → QUILL
    if (data['description'] != null &&
        data['description'].toString().isNotEmpty) {
      _assignmentController = QuillController(
        document: Document()..insert(0, data['description']),
        selection: const TextSelection.collapsed(offset: 0),
      );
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
      appBar: CustomAppBar(title: 'Edit Assignment'),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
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

                  suffix: IconButton(
                    icon: Icon(
                      isSubjectDropDown ? Icons.expand_less : Icons.expand_more,
                      color: AppColors.profilegreyText,
                      size: 22,
                    ),
                    onPressed: _toggleSubjectDropDown,
                  ),
                ),
                if (isSubjectDropDown)
                  CustomDropdownList(
                    items: subjects,
                    selectedValue: selectedSubject.toString(),
                    onItemSelected: (value) {
                      setState(() {
                        selectedSubject = value;
                        subjectController.text = value;
                        isSubjectDropDown = false;
                        _mergeValues();
                      });
                    },
                    title: 'Select Subject',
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

                  suffix: IconButton(
                    icon: Icon(
                      isClassDropDown ? Icons.expand_less : Icons.expand_more,
                      color: AppColors.profilegreyText,
                      size: 22,
                    ),
                    onPressed: _toggleClassDropDown,
                  ),
                ),
                if (isClassDropDown)
                  CustomDropdownList(
                    items: classes,
                    selectedValue: selectedClass.toString(),
                    onItemSelected: (value) {
                      setState(() {
                        selectedClass = value;
                        classController.text = value;
                        isClassDropDown = false;
                        _mergeValues();
                      });
                    },
                    title: 'Select Class',
                  ),

                SizedBox(height: 15),
                //Select Class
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
                            text: 'Assign Date',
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
                            text: 'Submit Date',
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
                            onTap: () => openAssignmentDatePickerDialog(
                              context,
                              subDateController,
                              false,
                              true,
                            ),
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
                  onTap: () async {
                    print('object');
                    final files =
                        await FilePickerHelper.pickMultipleDocuments();

                    if (files.isNotEmpty) {
                      setState(() {
                        pickedFiles = files;

                        // comma separated names
                        attachController.text = files
                            .map((e) => e.name)
                            .join(', ');
                      });
                    }
                  },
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

                              InkWell(
                                onTap: () {
                                  setState(() {
                                    pickedFiles.removeAt(index);
                                    attachController.text = pickedFiles
                                        .map((e) => e.name)
                                        .join(', ');
                                  });
                                },
                                child: const Icon(
                                  Icons.close,
                                  size: 16,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),

                SizedBox(height: 8),
                CustomText(
                  text: 'Supported file is .pdf and .doc max size is 5MB',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                ),
                SizedBox(height: 15),
                CustomText(
                  text: 'Assignment',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 8),
                Container(
                  // width: size.width,
                  decoration: BoxDecoration(
                    color: AppColors.tabBarBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      /// TOOLBAR
                      QuillSimpleToolbar(
                        controller: _assignmentController,
                        config: const QuillSimpleToolbarConfig(
                          showClearFormat: false,
                          showBoldButton: true,
                          showItalicButton: false,
                          showListBullets: true,
                          showListNumbers: true,
                          showSubscript: false,
                          showSuperscript: false,
                          showColorButton: false,
                          showAlignmentButtons: false,
                          showInlineCode: false,
                          showListCheck: false,
                          showBackgroundColorButton: false,
                          showFontSize: false,
                          showFontFamily: false,
                          showSearchButton: false,
                          showIndent: false,
                          showHeaderStyle: false,
                          showUndo: false,
                          showRedo: false,
                          showClipboardPaste: false,
                          showStrikeThrough: false,
                          showUnderLineButton: true,

                          showCodeBlock: false,
                          showQuote: false,
                          showLink: true,
                        ),
                      ),

                      /// EDITOR
                      Container(
                        height: 150,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        child: QuillEditor(
                          controller: _assignmentController,
                          focusNode: _assignmentFocusNode,
                          scrollController: _assignmentScrollController,
                          config: QuillEditorConfig(
                            placeholder: 'Type assignment here...',
                            padding: EdgeInsets.all(15),
                            customStyles: DefaultStyles(
                              placeHolder: DefaultTextBlockStyle(
                                TextStyle(
                                  fontSize: 16,
                                  color: AppColors.profilegreyText,
                                ),
                                HorizontalSpacing(0.0, 0.0),
                                VerticalSpacing(0.0, 0.0),
                                VerticalSpacing(0.0, 0.0),
                                BoxDecoration(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: 'Active',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        value: isActive,
                        activeColor: AppColors.backgroundColor,
                        activeTrackColor: AppColors.primaryColor,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: Colors.grey.shade400,
                        onChanged: (value) {
                          setState(() {
                            isActive = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                CustomButton(
                  borderRadius: 5,
                  gradient: AppColors.themeGradient,
                  child: CustomText(
                    text: 'Update',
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
