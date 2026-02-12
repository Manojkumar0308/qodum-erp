import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'custom_text.dart';

class CustomTableCalendar extends StatefulWidget {
  final DateTime initialDate;
  final ValueChanged<DateTime> onDateSelected;
  final bool enableFutureDates;
  final bool enablePastDates;
  final int startYear;
  final int endYear;

  const CustomTableCalendar({
    super.key,
    required this.initialDate,
    required this.onDateSelected,
    this.enableFutureDates = true,
    this.enablePastDates = true,
    this.startYear = 2000,
    this.endYear = 2100,
  });

  @override
  State<CustomTableCalendar> createState() => _CustomTableCalendarState();
}

class _CustomTableCalendarState extends State<CustomTableCalendar> {
  late DateTime _focusedDate;
  DateTime? _selectedDate;

  bool showYearPicker = false;

  final List<String> _weekDays = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];

  final List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  void initState() {
    super.initState();
    _focusedDate = DateTime(widget.initialDate.year, widget.initialDate.month);
    _selectedDate = widget.initialDate;
  }

  int _daysInMonth(DateTime date) => DateTime(date.year, date.month + 1, 0).day;

  int _firstWeekday(DateTime date) =>
      DateTime(date.year, date.month, 1).weekday % 7;

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isDisabled(DateTime date) {
    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);

    if (!widget.enableFutureDates && date.isAfter(normalizedToday)) {
      return true;
    }
    if (!widget.enablePastDates && date.isBefore(normalizedToday)) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final daysCount = _daysInMonth(_focusedDate);
    final firstOffset = _firstWeekday(_focusedDate);

    return Container(
      height: MediaQuery.of(context).size.height * 0.42,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.tabBarBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 8),

          /// WEEK DAYS
          Row(
            children: _weekDays
                .map(
                  (d) => Expanded(
                    child: Center(
                      child: CustomText(
                        text: d,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.profilegreyText,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: 6),

          /// GRID
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemCount: daysCount + firstOffset,
              itemBuilder: (context, index) {
                if (index < firstOffset) return const SizedBox();

                final day = index - firstOffset + 1;
                final date = DateTime(
                  _focusedDate.year,
                  _focusedDate.month,
                  day,
                );

                final isSelected =
                    _selectedDate != null && _isSameDay(date, _selectedDate!);
                final isToday = _isSameDay(date, DateTime.now());
                final isDisabled = _isDisabled(date);

                return GestureDetector(
                  onTap: isDisabled
                      ? null
                      : () {
                          setState(() => _selectedDate = date);
                          widget.onDateSelected(date);
                        },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryColor
                          : isToday
                          ? AppColors.primaryColor.withOpacity(0.2)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: AppColors.profilegreyText.withOpacity(0.3),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: CustomText(
                      text: '$day',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDisabled
                          ? Colors.grey
                          : isSelected
                          ? Colors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// HEADER WITH YEAR PICK
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {
            setState(() {
              _focusedDate = DateTime(
                _focusedDate.year,
                _focusedDate.month - 1,
              );
            });
          },
        ),

        /// MONTH + YEAR (CLICKABLE)
        InkWell(
          onTap: () => _showYearPicker(),
          child: CustomText(
            text: '${_months[_focusedDate.month - 1]} ${_focusedDate.year}',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {
            setState(() {
              _focusedDate = DateTime(
                _focusedDate.year,
                _focusedDate.month + 1,
              );
            });
          },
        ),
      ],
    );
  }

  /// YEAR PICKER DIALOG
  void _showYearPicker() {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            padding: const EdgeInsets.all(12),
            height: 300,
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: widget.endYear - widget.startYear + 1,
              itemBuilder: (context, index) {
                final year = widget.startYear + index;
                final isSelected = year == _focusedDate.year;

                return InkWell(
                  onTap: () {
                    setState(() {
                      _focusedDate = DateTime(year, _focusedDate.month);
                    });
                    Navigator.pop(context);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: AppColors.profilegreyText.withOpacity(0.3),
                      ),
                    ),
                    child: CustomText(
                      text: '$year',
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
