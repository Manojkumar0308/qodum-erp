import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_text.dart';

class PaymentDetailWidget extends StatefulWidget {
  const PaymentDetailWidget({super.key});

  @override
  State<PaymentDetailWidget> createState() => _PaymentDetailWidgetState();
}

class _PaymentDetailWidgetState extends State<PaymentDetailWidget> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Fee Detail', showBackButton: true),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            // Profile Image
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Image.asset(
                                'assets/images/ward_profile.png',
                              ),
                            ),
                            const SizedBox(width: 10),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                          color: AppColors.feegreyText
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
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
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                CustomText(
                                  text: 'Pay Date: ',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 2.0),
                                  child: CustomText(
                                    text: '01 May,2025',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.profilegreyText,
                                  ),
                                ),
                              ],
                            ),
                            Spacer(),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                CustomText(
                                  text: 'Paid Amt: ',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 2.0),
                                  child: CustomText(
                                    text: '₹18000.00',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.profilegreyText,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                CustomText(
                                  text: 'Receipt No: ',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 2.0),
                                  child: CustomText(
                                    text: '5342',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.profilegreyText,
                                  ),
                                ),
                              ],
                            ),
                            Spacer(),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,

                              children: [
                                CustomText(
                                  text: 'Payment Mode: ',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 2.0),
                                  child: CustomText(
                                    text: 'Cash',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.profilegreyText,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                CustomText(
                  text: 'Fee Summary',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 15),
                Container(
                  width: size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [paymentSummaryTable()],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                CustomText(
                  text: 'Amount Summary',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 15),
                Container(
                  width: size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [amountSummaryTable()],
                    ),
                  ),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget paymentSummaryTable() {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(2.5), // heading
        1: FlexColumnWidth(0.3), // :
        2: FlexColumnWidth(4), // value
      },
      children: [
        _summaryRow('Receipt No', '5342'),
        _summaryRow('Amount Paid', '₹18,000.00'),
        _summaryRow('Date of Payment', '01 May, 2025'),
        _summaryRow('Installment', 'April-May/June-July/Aug-Sep/Oct-Nov'),
        _summaryRow('Fee Type', 'Tuition Fee/Sports Fee/Lab Fee'),
        _summaryRow('Payment Mode', 'Cash'),
        _summaryRow('Transaction ID', 'TXN45879632'),
      ],
    );
  }

  TableRow _summaryRow(String title, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: CustomText(
            text: title,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: CustomText(
            text: ':',
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: CustomText(
            text: value,
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: AppColors.profilegreyText,
            lineHeight: 1.4,
          ),
        ),
      ],
    );
  }

  //Amount summary widget
  Widget amountSummaryTable() {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(2.5), // fee name
        1: FlexColumnWidth(0.3), // :
        2: FlexColumnWidth(4), // amount
      },
      children: [
        _amountRow('Tuition Fee', '₹12,000.00'),
        _amountRow('Lab Fee', '₹3,000.00'),
        _amountRow('Exam Fee', '₹2,000.00'),
        _amountRow('Sports Fee', '₹1,000.00'),
        _amountRow('Total Paid', '₹18,000.00', isTotal: true),
      ],
    );
  }

  TableRow _amountRow(String title, String value, {bool isTotal = false}) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: CustomText(
            text: title,
            fontSize: isTotal ? 15 : 14,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: CustomText(
            text: ':',
            fontSize: isTotal ? 15 : 14,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: CustomText(
            text: value,
            fontSize: isTotal ? 15 : 13,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
            color: isTotal ? AppColors.primaryColor : AppColors.profilegreyText,
          ),
        ),
      ],
    );
  }
}
