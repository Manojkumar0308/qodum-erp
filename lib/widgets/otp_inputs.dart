import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/app_colors.dart';
import 'custom_text.dart';

class OtpInputFields extends StatefulWidget {
  const OtpInputFields({super.key});

  @override
  _OtpInputFieldsState createState() => _OtpInputFieldsState();
}

class _OtpInputFieldsState extends State<OtpInputFields> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  void clearOtp() {
    for (var c in _controllers) {
      c.clear();
    }
    _focusNodes.first.requestFocus(); // again focus to first field
  }

  @override
  void initState() {
    super.initState();
    _focusNodes.first.requestFocus();
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 45,
      height: 45,
      child: TextField(
        cursorColor: AppColors.textPrimary,
        cursorWidth: 1.2,
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        maxLength: 1,
        decoration: InputDecoration(
          counterText: "",
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: Colors.blue),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 5) {
              _focusNodes[index + 1].requestFocus(); // next focus
            } else {
              _focusNodes[index].unfocus(); // last box remove keyboard
            }
          } else {
            if (index > 0) {
              _focusNodes[index - 1].requestFocus(); // back focus
            }
          }
        },
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(6, (index) => _buildOtpBox(index)),
        ),
        SizedBox(height: 15),
        InkWell(
          onTap: () {
            clearOtp();
          },
          child: SizedBox(
            width: size.width * 0.35,

            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 0),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.refresh,
                      color: AppColors.primaryColor,
                      size: 18,
                    ),
                    SizedBox(width: 2),
                    CustomText(
                      text: 'Reset',

                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
