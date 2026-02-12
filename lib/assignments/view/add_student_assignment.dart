import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../utils/app_colors.dart';
import '../../utils/methods/calender_dialog.dart';
import '../../utils/methods/file_pick_method.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';

class AddAssignmentWidget extends StatefulWidget {
  const AddAssignmentWidget({super.key});

  @override
  State<AddAssignmentWidget> createState() => _AddAssignmentWidgetState();
}

class _AddAssignmentWidgetState extends State<AddAssignmentWidget> {
  TextEditingController subNameController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController assignedOnController = TextEditingController();
  TextEditingController submittedOnController = TextEditingController();
  TextEditingController attachmentController = TextEditingController();
  List<PlatformFile> pickedFiles = [];
  @override
  void initState() {
    final now = DateTime.now();
    submittedOnController.text =
        '${now.day.toString().padLeft(2, '0')}/'
        '${now.month.toString().padLeft(2, '0')}/'
        '${now.year}';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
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
              hintText: 'Subject Name',
              controller: subNameController,
              prefix: SvgPicture.asset(
                'assets/images/subject_svg.svg',
                height: 15,
              ),
              color: AppColors.tabBarBg,
            ),
            SizedBox(height: 15),
            CustomText(
              text: 'Title',
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 8),
            CustomTextField(
              hintText: 'Add Title',
              controller: titleController,
              prefix: SvgPicture.asset(
                'assets/images/title_svg.svg',
                height: 15,
              ),
              color: AppColors.tabBarBg,
            ),
            SizedBox(height: 15),
            CustomText(
              text: 'Description',
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: 8),
            CustomTextField(
              hintText: 'Add Description',
              controller: descriptionController,
              prefix: SvgPicture.asset(
                'assets/images/fees_type.svg',
                height: 15,
              ),
              color: AppColors.tabBarBg,
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Assigned on',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: 10),
                        CustomTextField(
                          hintText: 'DD/MM/YYYY',
                          controller: assignedOnController,
                          prefix: SvgPicture.asset(
                            'assets/images/calender.svg',
                            height: 15,
                          ),
                          color: AppColors.tabBarBg,
                          readOnly: true,
                          onTap: () => openAssignmentDatePickerDialog(
                            context,
                            assignedOnController,
                            true,
                            false,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'To be submitted on',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: 10),
                        CustomTextField(
                          hintText: 'DD/MM/YYYY',
                          controller: submittedOnController,
                          prefix: SvgPicture.asset(
                            'assets/images/calender.svg',
                            height: 15,
                          ),
                          color: AppColors.tabBarBg,
                          readOnly: true,
                          onTap: () => openAssignmentDatePickerDialog(
                            context,
                            subNameController,
                            false,
                            false,
                          ),
                        ),
                      ],
                    ),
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
              controller: attachmentController,
              prefix: SvgPicture.asset(
                'assets/images/mi_attachment.svg',
                height: 15,
              ),
              color: AppColors.tabBarBg,
              readOnly: true,
              onTap: () async {
                // print('object');
                final files = await FilePickerHelper.pickMultipleDocuments();

                if (files.isNotEmpty) {
                  setState(() {
                    pickedFiles = files;

                    attachmentController.text = files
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
                                attachmentController.text = pickedFiles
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
            SizedBox(height: 25),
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
    );
  }
}
