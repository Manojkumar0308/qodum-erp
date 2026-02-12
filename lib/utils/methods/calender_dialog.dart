import 'package:flutter/material.dart';

import '../../widgets/custom_table_calender.dart';

void openAssignmentDatePickerDialog(
  BuildContext context,
  TextEditingController controller,
  bool isenablePast,
  bool isenableFuture,
) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomTableCalendar(
          enablePastDates: isenablePast,
          enableFutureDates: isenableFuture,
          initialDate: DateTime.now(),
          onDateSelected: (date) {
            controller.text =
                '${date.day.toString().padLeft(2, '0')}/'
                '${date.month.toString().padLeft(2, '0')}/'
                '${date.year}';

            Navigator.pop(context);
          },
        ),
      );
    },
  );
}
