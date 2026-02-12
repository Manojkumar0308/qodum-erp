import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_text.dart';

class CustomDropdownList extends StatelessWidget {
  final String title;
  final List<String> items;
  final Function(String) onItemSelected;
  final String selectedValue;
  final EdgeInsetsGeometry? margin;
  final double? maxHeight;

  const CustomDropdownList({
    super.key,
    required this.title,
    required this.items,
    required this.onItemSelected,
    required this.selectedValue,
    this.margin,
    this.maxHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.only(top: 5, bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight ?? 300),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.08),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              child: Center(
                child: CustomText(
                  text: title,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
            ),

            // List items
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const ClampingScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return InkWell(
                    onTap: () => onItemSelected(item),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.grey.shade200,
                            width: index == items.length - 1 ? 0 : 1,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              text: item,
                              fontSize: 14,
                              color: item == selectedValue
                                  ? AppColors.primaryColor
                                  : Colors.black,
                              fontWeight: item == selectedValue
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                          if (item == selectedValue)
                            Icon(
                              Icons.check,
                              size: 18,
                              color: AppColors.primaryColor,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
