import 'package:flutter/material.dart';

import '../assignments/view/model/grade_model.dart';
import 'custom_text.dart';

class CustomGradeDialog extends StatelessWidget {
  final String title;
  final List<GradeModel> grades;
  final LinearGradient headerGradient;
  final Color gradeColor;
  final Color rangeColor;
  final double maxHeight;
  final VoidCallback? onClose;
  final ValueChanged<GradeModel>? onSelect;
  final String? selectedGrade;

  CustomGradeDialog({
    super.key,
    required this.title,
    required this.grades,
    required this.headerGradient,
    required this.gradeColor,
    required this.rangeColor,
    this.maxHeight = 350,
    this.onClose,
    this.onSelect,
    this.selectedGrade,
  });

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final double calculatedHeight = (grades.length * 52.0 + 70).clamp(
      120,
      maxHeight,
    );

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: calculatedHeight,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Column(
          children: [
            /// 🔵 HEADER
            Container(
              decoration: BoxDecoration(
                gradient: headerGradient,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(26),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const Spacer(),
                  CustomText(
                    text: title,
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: onClose ?? () => Navigator.pop(context),
                    child: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),

            /// 📋 LIST
            SizedBox(
              height: calculatedHeight - 60,
              child: ScrollbarTheme(
                data: ScrollbarThemeData(
                  thumbColor: MaterialStateProperty.all(
                    gradeColor.withOpacity(0.8),
                  ),
                  trackColor: MaterialStateProperty.all(
                    gradeColor.withOpacity(0.1),
                  ),
                  thickness: MaterialStateProperty.all(5),
                  radius: const Radius.circular(10),
                ),
                child: Directionality(
                  textDirection: TextDirection.rtl, // 👈 scrollbar LEFT
                  child: Scrollbar(
                    controller: _scrollController,
                    thumbVisibility: true,
                    child: Directionality(
                      textDirection: TextDirection.ltr, // 👈 text normal
                      child: ListView.separated(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        itemCount: grades.length,
                        separatorBuilder: (_, __) => const Divider(height: 18),
                        itemBuilder: (context, index) {
                          final grade = grades[index];

                          return InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: () {
                              onSelect?.call(grade);
                              Navigator.pop(context);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 8,
                              ),

                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: grade.grade,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: gradeColor,
                                  ),
                                  CustomText(
                                    text: grade.range,
                                    fontSize: 14,
                                    color: rangeColor,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "No grades available",
        style: TextStyle(fontSize: 16, color: Colors.grey),
      ),
    );
  }
}
