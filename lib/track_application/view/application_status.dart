import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import '../../utils/app_colors.dart';

class ApplicationStatus extends StatelessWidget {
  const ApplicationStatus({super.key});

  // 🔁 CHANGE STATUS HERE
  final ApplicationStatusModel data = const ApplicationStatusModel(
    status: ApplicationStatusType.submitted,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Application Status'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _StatusStepper(status: data.status),
            const SizedBox(height: 30),
            _StatusContent(status: data.status),
          ],
        ),
      ),
    );
  }
}

enum ApplicationStatusType { submitted, reviewing, success }

class ApplicationStatusModel {
  final ApplicationStatusType status;

  const ApplicationStatusModel({required this.status});
}

class _StatusStepper extends StatelessWidget {
  final ApplicationStatusType status;

  const _StatusStepper({required this.status});

  Color _dotColor(int index) {
    if (status == ApplicationStatusType.submitted && index == 0) {
      return Colors.green;
    }
    if (status == ApplicationStatusType.reviewing && index <= 1) {
      return Colors.green;
    }
    if (status == ApplicationStatusType.success) {
      return Colors.green;
    }
    return Colors.grey.shade300;
  }

  Color _lineColor(int index) {
    if (status == ApplicationStatusType.reviewing && index == 0) {
      return Colors.green;
    }
    if (status == ApplicationStatusType.success && index <= 1) {
      return Colors.green;
    }
    return Colors.grey.shade300;
  }

  String _getStatusImage() {
    switch (status) {
      case ApplicationStatusType.submitted:
        return 'assets/images/submission.png';
      case ApplicationStatusType.reviewing:
        return 'assets/images/review-bg.png';
      case ApplicationStatusType.success:
        return 'assets/images/validate.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// LEFT – STEPPER
            Column(
              children: List.generate(3, (index) {
                return Column(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: _dotColor(index),
                        shape: BoxShape.circle,
                      ),
                    ),
                    if (index != 2)
                      Container(width: 2, height: 40, color: _lineColor(index)),
                  ],
                );
              }),
            ),

            const SizedBox(width: 16),

            /// CENTER – STATUS TEXT
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _StatusText('Submitted'),
                SizedBox(height: 34),
                _StatusText('Reviewing'),
                SizedBox(height: 34),
                _StatusText('Validated'),
              ],
            ),

            const Spacer(),

            /// RIGHT – IMAGE (EMPTY SPACE USE)
            Center(
              child: Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Image.asset(_getStatusImage(), fit: BoxFit.cover),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusText extends StatelessWidget {
  final String text;
  const _StatusText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }
}

class _StatusContent extends StatelessWidget {
  final ApplicationStatusType status;

  const _StatusContent({required this.status});

  double _getImageHeight() {
    switch (status) {
      case ApplicationStatusType.submitted:
        return 200;
      case ApplicationStatusType.reviewing:
        return 220;
      case ApplicationStatusType.success:
        return 100;
    }
  }

  @override
  Widget build(BuildContext context) {
    String image;
    String title;
    String description;

    switch (status) {
      case ApplicationStatusType.submitted:
        image = 'assets/images/submission.png';
        title = 'Application Submitted';
        description =
            'Your admission form has been successfully submitted. '
            'Our team will review your application shortly. '
            'Please keep checking the application status for updates.';
        break;

      case ApplicationStatusType.reviewing:
        image = 'assets/images/review-bg.png';
        title = 'Application Under Review';
        description =
            'Your application is currently under review. '
            'We are carefully verifying your details and documents. '
            'You will be notified as soon as the review process is completed.';
        break;

      case ApplicationStatusType.success:
        image = 'assets/images/validate.png';
        title = 'Application Validated Successfully';
        description =
            'Congratulations! Your admission form has been successfully validated. '
            'The examination date and details will be available in the Admit Card section. '
            'Please download your admit card from there and appear for the examination.';
        break;
    }

    return Column(
      children: [
        Image.asset(image, height: _getImageHeight()),
        // const SizedBox(height: 20),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade700,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
