import 'package:flutter/material.dart';

import '../../widgets/not_submit_assignment_card.dart';

class NotSubmitted extends StatelessWidget {
  const NotSubmitted({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        const SizedBox(height: 25),

        NotSubmitAssignmentCard(
          size: size,
          title: 'Test Hw',
          desc:
              'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
          assDate: '01 May,2025',
          lastSubmitDate: '08 May,2025',
          subject: 'ECONOMICS',
          status: 'Expired',
        ),
      ],
    );
  }
}
