import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/fee_reciept_cards.dart';

class ReceiptWidget extends StatefulWidget {
  const ReceiptWidget({super.key});

  @override
  State<ReceiptWidget> createState() => _ReceiptWidgetState();
}

class _ReceiptWidgetState extends State<ReceiptWidget> {
  TextEditingController yearController = TextEditingController();
  bool isYearDropDown = false;

  final List<Map<String, dynamic>> feeYearsData = [
    {
      "year": "2024-2025",
      "receipts": [
        {
          "date": "11-Jun-2025",
          "receiptNo": "842",
          "paymentMode": "Cash",
          "paidAmount": "18500.00",
          "installment": "April-May/June-July",
          "admNo": "1234",
          "class": "11-C",
        },
        {
          "date": "15-Mar-2025",
          "receiptNo": "756",
          "paymentMode": "Online",
          "paidAmount": "12500.00",
          "installment": "Jan-Feb/Mar-Apr",
          "admNo": "4534",
          "class": "1-A",
        },
        {
          "date": "10-Dec-2024",
          "receiptNo": "623",
          "paymentMode": "Cheque",
          "paidAmount": "15000.00",
          "installment": "Nov-Dec/Jan-Feb",
          "admNo": "4534",
          "class": "1-A",
        },
      ],
    },
    {
      "year": "2023-2024",
      "receipts": [
        {
          "date": "20-May-2024",
          "receiptNo": "521",
          "paymentMode": "Online",
          "paidAmount": "17500.00",
          "installment": "Mar-Apr/May-Jun",
          "admNo": "4534",
          "class": "1-A",
        },
        {
          "date": "12-Feb-2024",
          "receiptNo": "489",
          "paymentMode": "Cash",
          "paidAmount": "16000.00",
          "installment": "Jan-Feb/Mar-Apr",
          "admNo": "4534",
          "class": "1-A",
        },
        {
          "date": "05-Nov-2023",
          "receiptNo": "412",
          "paymentMode": "Online",
          "paidAmount": "14000.00",
          "installment": "Oct-Nov/Dec-Jan",
          "admNo": "4534",
          "class": "1-A",
        },
      ],
    },
    {
      "year": "2022-2023",
      "receipts": [
        {
          "date": "25-Apr-2023",
          "receiptNo": "356",
          "paymentMode": "Cash",
          "paidAmount": "15500.00",
          "installment": "Mar-Apr/May-Jun",
          "admNo": "4534",
          "class": "1-A",
        },
        {
          "date": "18-Jan-2023",
          "receiptNo": "298",
          "paymentMode": "Cheque",
          "paidAmount": "13500.00",
          "installment": "Dec-Jan/Feb-Mar",
          "admNo": "4534",
          "class": "1-A",
        },
      ],
    },
    {
      "year": "2021-2022",
      "receipts": [
        {
          "date": "30-Mar-2022",
          "receiptNo": "245",
          "paymentMode": "Cash",
          "paidAmount": "14500.00",
          "installment": "Feb-Mar/Apr-May",
          "admNo": "4534",
          "class": "1-A",
        },
        {
          "date": "15-Dec-2021",
          "receiptNo": "187",
          "paymentMode": "Online",
          "paidAmount": "12500.00",
          "installment": "Nov-Dec/Jan-Feb",
          "admNo": "45346567576",
          "class": "1-A",
        },
      ],
    },

    {"year": "2020-2021", "receipts": [
       
      ],
    },
  ];

  // Get list of years from data
  List<String> get feeYears {
    return feeYearsData.map((item) => item["year"] as String).toList();
  }

  // Get receipts for selected year
  List<Map<String, dynamic>> get currentYearReceipts {
    final year = yearController.text;
    final yearData = feeYearsData.firstWhere(
      (item) => item["year"] == year,
      orElse: () => {"year": year, "receipts": []},
    );
    return List<Map<String, dynamic>>.from(yearData["receipts"] ?? []);
  }

  void _toggleYearDropdown() {
    setState(() {
      isYearDropDown = !isYearDropDown;
    });
  }

  void _selectYear(String year) {
    setState(() {
      yearController.text = year;
      isYearDropDown = false;
    });
  }

  _init() async {
    setState(() {
      if (feeYears.isNotEmpty) {
        yearController.text = feeYears.first;
      }
    });
  }

  @override
  void initState() {
    _init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15),

          CustomText(
            text: 'Select Year',
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),

          const SizedBox(height: 8),

          CustomTextField(
            controller: yearController,
            prefix: SvgPicture.asset('assets/images/calender.svg', height: 16),
            color: AppColors.tabBarBg,
            readOnly: true,
            suffix: IconButton(
              icon: Icon(
                isYearDropDown ? Icons.expand_less : Icons.expand_more,
                color: AppColors.profilegreyText,
                size: 22,
              ),
              onPressed: _toggleYearDropdown,
            ),
          ),

          if (isYearDropDown)
            CustomDropdownList(
              title: 'Select Year',
              items: feeYears,
              onItemSelected: _selectYear,
              selectedValue: yearController.text,
            ),

          const SizedBox(height: 15),

          /// LIST DATA
          if (currentYearReceipts.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: currentYearReceipts.length,
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final receipt = currentYearReceipts[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: FeeRecieptCards(
                      years: receipt['date'],
                      reciept: receipt['receiptNo'],
                      amount: receipt['paidAmount'],
                      payMode: receipt['paymentMode'],
                      installments: receipt['installment'],
                      admNo: receipt['admNo'],
                      clas: receipt['class'],
                      onTap: () {
                        context.push(RoutesName.payDetail);
                      },
                    ),
                  );
                },
              ),
            ),

          /// EMPTY STATE (PERFECT CENTER)
          if (currentYearReceipts.isEmpty)
            Flexible(
              child: SizedBox(
                height: height * 0.55, // 👈 screen based center
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.receipt_long,
                        size: 80,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 10),
                      CustomText(
                        text: 'No receipts found for ${yearController.text}',
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
