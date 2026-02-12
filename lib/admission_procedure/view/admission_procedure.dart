import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import '../../utils/app_colors.dart';

class AdmissionProcedureScreen extends StatefulWidget {
  const AdmissionProcedureScreen({super.key});

  @override
  State<AdmissionProcedureScreen> createState() =>
      _AdmissionProcedureScreenState();
}

class _AdmissionProcedureScreenState extends State<AdmissionProcedureScreen> {
  int visibleCount = 0;

  final List<_StepData> steps = const [
    _StepData(
      step: '01',
      title: 'Fill Admission Form',
      description:
          'Students must fill in their personal and academic details carefully using the application.',
      icon: LucideIcons.fileText,
    ),
    _StepData(
      step: '02',
      title: 'Receive Registration Number',
      description:
          'After successful submission, a unique Registration Number will be generated for future reference.',
      icon: LucideIcons.badgeCheck,
    ),
    _StepData(
      step: '03',
      title: 'Track Application Status',
      description:
          'Using the registration number, students can track the real-time status of their admission application.',
      icon: LucideIcons.search,
    ),
    _StepData(
      step: '04',
      title: 'Download Admit Card',
      description:
          'Once the application is approved, students can download their admit card from the Download Admit Card section.',
      icon: LucideIcons.download,
    ),
    _StepData(
      step: '05',
      title: 'Appear for Examination',
      description:
          'Students must appear for the examination on the scheduled date and time as mentioned on the admit card.',
      icon: LucideIcons.penTool,
    ),
    _StepData(
      step: '06',
      title: 'View Result',
      description:
          'After giving the examination, students can view their results in the Result section of the app after 7 days.',
      icon: LucideIcons.bookOpenCheck,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _showSteps();
  }

  void _showSteps() async {
    for (int i = 0; i < steps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 420));
      if (!mounted) return;
      setState(() => visibleCount++);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Admission Procedure'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: Column(
            children: List.generate(steps.length, (index) {
              final isVisible = index < visibleCount;

              return AnimatedOpacity(
                duration: const Duration(milliseconds: 850),
                curve: Curves.easeOut,
                opacity: isVisible ? 1 : 0,
                child: AnimatedSlide(
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeOutQuart,
                  offset: isVisible ? Offset.zero : const Offset(0, 0.05),
                  child: _StepperItem(
                    data: steps[index],
                    isLast: index == steps.length - 1,
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _StepperItem extends StatelessWidget {
  final _StepData data;
  final bool isLast;

  const _StepperItem({required this.data, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.themeGradient,
              ),
              child: Icon(data.icon, color: Colors.white, size: 22),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 90,
                color: AppColors.primaryColor.withOpacity(0.3),
              ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Container(
            // margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'Step ${data.step}',
                  fontSize: 12,
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 4),
                CustomText(
                  text: data.title,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 6),
                CustomText(
                  text: data.description,
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StepData {
  final String step;
  final String title;
  final String description;
  final IconData icon;

  const _StepData({
    required this.step,
    required this.title,
    required this.description,
    required this.icon,
  });
}
