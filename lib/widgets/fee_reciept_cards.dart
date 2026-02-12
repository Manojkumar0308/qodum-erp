import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class FeeRecieptCards extends StatelessWidget {
  const FeeRecieptCards({
    super.key,
    required this.years,
    required this.reciept,
    required this.amount,
    required this.payMode,
    required this.installments,
    required this.admNo,
    required this.clas,
    required this.onTap,
  });
  final String years;
  final String reciept;
  final String amount;
  final String payMode;
  final String installments;
  final String admNo;
  final String clas;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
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
      child: SizedBox(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomText(
                          text: years,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryColor,
                        ),
                        Spacer(),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            CustomText(
                              text: 'Class: ',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.profilegreyText,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 2.0),
                              child: CustomText(
                                text: clas,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: AppColors.profilegreyText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Divider(color: AppColors.profileDivider),
                    SizedBox(height: 4),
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
                                text: reciept,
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
                                text: payMode,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: AppColors.profilegreyText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: 'Paid Amount: ',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 2.0),
                          child: CustomText(
                            text: '₹$amount',
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColors.profilegreyText,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Installment: ',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 2.0),
                            child: CustomText(
                              text: installments,
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColors.profilegreyText,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              lineHeight: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      height: 35,
                      decoration: BoxDecoration(
                        gradient: AppColors.themeGradient,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.visibility,
                              size: 17,
                              color: AppColors.backgroundColor,
                            ),
                            SizedBox(width: 5),
                            CustomText(
                              text: 'View',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.backgroundColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 2),
                Expanded(
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 35,
                      decoration: BoxDecoration(
                        gradient: AppColors.themeGradient,
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.download,
                              size: 18,
                              color: AppColors.backgroundColor,
                            ),
                            SizedBox(width: 5),
                            CustomText(
                              text: 'Download',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.backgroundColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
