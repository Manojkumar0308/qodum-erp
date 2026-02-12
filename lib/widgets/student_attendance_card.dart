import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../attendance/view/attendance.dart';
import '../utils/app_colors.dart';
import 'app_network_image.dart';

class StudentAttendanceCard extends StatefulWidget {
  final Map<String, dynamic> student;
  final String subject;
  final Map<String, dynamic> period;

  const StudentAttendanceCard({
    super.key,
    required this.student,
    required this.subject,
    required this.period,
  });

  @override
  State<StudentAttendanceCard> createState() => _StudentAttendanceCardState();
}

class _StudentAttendanceCardState extends State<StudentAttendanceCard> {
  AttendanceStatus _status = AttendanceStatus.select;

  /// 🔹 LABEL
  String statusToLabel(AttendanceStatus status) {
    switch (status) {
      case AttendanceStatus.present:
        return 'P';
      case AttendanceStatus.absent:
        return 'A';
      case AttendanceStatus.leave:
        return 'L';
      default:
        return 'Select';
    }
  }

  /// 🔹 COLOR
  Color statusColor(AttendanceStatus status) {
    switch (status) {
      case AttendanceStatus.present:
        return Colors.green;
      case AttendanceStatus.absent:
        return Colors.red;
      case AttendanceStatus.leave:
        return AppColors.progressBarColor;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          /// PROFILE IMAGE
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.profileDivider),
            ),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SvgPicture.network(
                  widget.student['profileImage'],
                  height: 50,
                  width: 50,
                  placeholderBuilder: (_) => Container(
                    height: 50,
                    width: 50,
                    alignment: Alignment.center,
                    child: CupertinoActivityIndicator(),
                  ),
                ),
                //  AppNetworkImage(
                //   imageUrl: widget.student['profileImage'],
                //   height: 50,
                //   width: 50,
                //   fit: BoxFit.cover,
                // ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          /// DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.student['name'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Roll No: ${widget.student['rollNo']} • ${widget.subject}",
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: AppColors.profilegreyText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${widget.period['startTime']} - ${widget.period['endTime']}",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.progressBarColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          _attendanceWidget(),
        ],
      ),
    );
  }

  Widget _attendanceWidget() {
    if (_status != AttendanceStatus.select) {
      return InkWell(
        onTap: () {
          setState(() {
            _status = AttendanceStatus.select;
          });
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 32,
          width: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: statusColor(_status),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            statusToLabel(_status),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButton<AttendanceStatus>(
        value: _status,
        underline: const SizedBox(),
        icon: const Icon(Icons.arrow_drop_down),
        items: AttendanceStatus.values.map((status) {
          return DropdownMenuItem(
            value: status,
            child: Text(
              statusToLabel(status),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          );
        }).toList(),
        onChanged: (val) {
          setState(() {
            _status = val!;
          });
        },
      ),
    );
  }
}
