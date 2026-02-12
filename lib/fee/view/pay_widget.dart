import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';

class PayWidget extends StatefulWidget {
  const PayWidget({super.key});

  @override
  State<PayWidget> createState() => _PayWidgetState();
}

class _PayWidgetState extends State<PayWidget> {
  // Dummy data for fees types
  final List<String> feesTypes = [
    'Exam Fee',
    'Tuition Fee',
    'Transport Fee',
    'Library Fee',
    'Sports Fee',
    'Development Fee',
    'Hostel Fee',
    'Activity Fee',
    'Lab Fee',
    'Computer Fee',
  ];

  // Dummy data for installments
  final List<String> installments = [
    'None Selected',
    'Full Payment',
    'April-May',
    'June-July',
    'August-September',
    'September-October',
    'November-December',
    'January-March',
  ];

  final List<String> feeYears = [
    "2021-2022",
    "2022-2023",
    "2023-2024",
    "2024-2025",
  ];

  // Controllers
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController feesTypeController = TextEditingController();
  TextEditingController installmentsController = TextEditingController();

  // Dropdown states
  bool isFeesTypeDropdownOpen = false;
  bool isInstallmentDropdownOpen = false;

  @override
  void initState() {
    super.initState();
    // Initialize with dummy data
    mobileController.text = "9889123450";
    emailController.text = "abc@gmail.com";
    feesTypeController.text = "Exam Fee";
    installmentsController.text = "None Selected";
  }

  @override
  void dispose() {
    mobileController.dispose();
    emailController.dispose();
    feesTypeController.dispose();
    installmentsController.dispose();
    super.dispose();
  }

  void _toggleFeesTypeDropdown() {
    setState(() {
      isFeesTypeDropdownOpen = !isFeesTypeDropdownOpen;
      // Close other dropdown if open
      if (isInstallmentDropdownOpen) {
        isInstallmentDropdownOpen = false;
      }
    });
  }

  void _toggleInstallmentDropdown() {
    setState(() {
      isInstallmentDropdownOpen = !isInstallmentDropdownOpen;
      // Close other dropdown if open
      if (isFeesTypeDropdownOpen) {
        isFeesTypeDropdownOpen = false;
      }
    });
  }

  void _selectFeesType(String type) {
    setState(() {
      feesTypeController.text = type;
      isFeesTypeDropdownOpen = false;
    });
  }

  void _selectInstallment(String installment) {
    setState(() {
      installmentsController.text = installment;
      isInstallmentDropdownOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                color: AppColors.backgroundColor,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      // Profile Image
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Image.asset('assets/images/ward_profile.png'),
                      ),
                      const SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: CustomText(
                                    text: 'Test Hw',
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.feegreyText.withOpacity(
                                      0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 3,
                                    ),
                                    child: CustomText(
                                      text: 'Class 11-C',
                                      fontSize: 12,
                                      color: AppColors.feegreyText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            CustomText(
                              text: 'Admission No. 5364',
                              fontSize: 12,
                              color: AppColors.feegreyText,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              CustomText(
                text: 'Mobile',
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 8),
              CustomTextField(
                controller: mobileController,
                prefix: SvgPicture.asset('assets/images/phone.svg', height: 13),
                color: AppColors.tabBarBg,
                readOnly: true,
              ),

              const SizedBox(height: 15),

              CustomText(
                text: 'Email',
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 8),
              CustomTextField(
                controller: emailController,
                prefix: SvgPicture.asset('assets/images/email.svg', height: 13),
                color: AppColors.tabBarBg,
                readOnly: true,
              ),

              const SizedBox(height: 15),

              CustomText(
                text: 'Fees Type',
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 8),
              CustomTextField(
                controller: feesTypeController,
                prefix: SvgPicture.asset(
                  'assets/images/fees_type.svg',
                  height: 15,
                ),
                color: AppColors.tabBarBg,
                readOnly: true,
                suffix: IconButton(
                  icon: Icon(
                    isFeesTypeDropdownOpen
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: AppColors.profilegreyText,
                    size: 22,
                  ),
                  onPressed: _toggleFeesTypeDropdown,
                ),
                // onTap: _toggleFeesTypeDropdown,
              ),

              // Fees Type Dropdown List
              if (isFeesTypeDropdownOpen)
                CustomDropdownList(
                  title: 'Fees Type',
                  items: feesTypes,
                  onItemSelected: _selectFeesType,
                  selectedValue: feesTypeController.text,
                ),

              const SizedBox(height: 15),

              CustomText(
                text: 'Installment',
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 8),
              CustomTextField(
                controller: installmentsController,
                prefix: SvgPicture.asset('assets/images/edit.svg', height: 18),
                color: AppColors.tabBarBg,
                readOnly: true,
                suffix: IconButton(
                  icon: Icon(
                    isInstallmentDropdownOpen
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: AppColors.profilegreyText,
                    size: 22,
                  ),
                  onPressed: _toggleInstallmentDropdown,
                ),
              ),

              // Installment Dropdown List
              if (isInstallmentDropdownOpen)
                CustomDropdownList(
                  title: 'Installments',
                  items: installments,
                  onItemSelected: _selectInstallment,
                  selectedValue: installmentsController.text,
                ),
              SizedBox(height: 35),
              CustomButton(
                gradient: AppColors.themeGradient,
                borderRadius: 5,
                child: CustomText(
                  text: 'Pay Now',
                  color: AppColors.backgroundColor,

                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 25),
              SizedBox(
                width: size.width,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {},

                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.all(0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    side: BorderSide(color: AppColors.primaryColor, width: 2),
                  ),
                  child: CustomText(
                    text: 'Download Receipt',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
