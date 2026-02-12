import 'package:flutter/material.dart';

import '../../assignments/view/model/grade_model.dart';
import '../../widgets/custom_grade_dialog.dart';

void showGradeDialog({
  required BuildContext context,
  required List<GradeModel> grades,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => CustomGradeDialog(
      title: "Grade",
      grades: grades,

      headerGradient: const LinearGradient(
        colors: [Color(0xff3F5BD9), Color(0xff4FA8E5)],
      ),
      gradeColor: const Color(0xff3F5BD9),
      rangeColor: Colors.grey,
    ),
  );
}
