import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/routes/routes_name.dart';
import 'package:quodum_school_erp/widgets/custom_button.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import '../../utils/app_colors.dart';

class OtpAuthenticationScreen extends StatefulWidget {
  const OtpAuthenticationScreen({super.key});

  @override
  State<OtpAuthenticationScreen> createState() =>
      _OtpAuthenticationScreenState();
}

class _OtpAuthenticationScreenState extends State<OtpAuthenticationScreen> {
  // Move controllers and focus nodes to parent widget
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  late Timer _timer;
  int _secondsRemaining = 30;
  bool _canResend = false;
  bool _allFieldsFilled = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _focusNodes.first.requestFocus();
    for (var controller in _controllers) {
      controller.addListener(_checkAllFieldsFilled);
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    for (var controller in _controllers) {
      controller.removeListener(_checkAllFieldsFilled);
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _secondsRemaining = 30;
    _canResend = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        if (mounted) {
          setState(() {
            _secondsRemaining--;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _canResend = true;
          });
        }
        _timer.cancel();
      }
    });
  }

  void _resendOtp() {
    if (_canResend) {
      print("Resending OTP...");
      clearOtp();
      _startTimer();
    }
  }

  void clearOtp() {
    for (var c in _controllers) {
      c.clear();
    }
    if (mounted) {
      setState(() {
        _allFieldsFilled = false;
      });
    }
    _focusNodes.first.requestFocus();
  }

  void _checkAllFieldsFilled() {
    bool allFilled = true;
    for (var controller in _controllers) {
      if (controller.text.isEmpty) {
        allFilled = false;
        break;
      }
    }

    if (allFilled != _allFieldsFilled && mounted) {
      setState(() {
        _allFieldsFilled = allFilled;
      });
    }
  }

  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 55,
      height: 55,
      child: TextField(
        cursorColor: Colors.black,
        cursorWidth: 1.2,
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        maxLength: 1,
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: Colors.grey.shade100,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade100, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade100, width: 0.5),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade100, width: 0.5),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 3) {
              _focusNodes[index + 1].requestFocus();
            } else {
              _focusNodes[index].unfocus();
            }
          } else {
            if (index > 0) {
              _focusNodes[index - 1].requestFocus();
            }
          }
          _checkAllFieldsFilled();
        },
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(backgroundColor: AppColors.backgroundColor, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Container(
                  height: 80,
                  width: 150,
                  child: Image.asset(
                    'assets/images/qodum_logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 50),
              CustomText(
                text: 'OTP Authentication',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              const SizedBox(height: 15),
              CustomText(
                text:
                    'An authentication code has been sent\nto your phone number *********15',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),

              // OTP Fields directly here (not in separate widget)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildOtpBox(0),
                  const SizedBox(width: 10),
                  _buildOtpBox(1),
                  const SizedBox(width: 10),
                  _buildOtpBox(2),
                  const SizedBox(width: 10),
                  _buildOtpBox(3),
                ],
              ),

              const SizedBox(height: 30),

              // Timer and Resend Section
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'Didn\'t receive code. ',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                  if (!_canResend)
                    CustomText(
                      text: 'Resend ( ${_secondsRemaining}s )',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                  if (_canResend)
                    TextButton(
                      onPressed: _resendOtp,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: CustomText(
                        text: 'Resend OTP',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryColor,
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 50),

              if (!_allFieldsFilled)
                SizedBox(
                  width: size.width * 0.7,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primaryColor,
                      side: BorderSide(
                        color: AppColors.primaryColor,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: CustomText(
                      text: 'Continue',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),

              if (_allFieldsFilled)
                CustomButton(
                  width: size.width * 0.8,
                  borderRadius: 5,
                  gradient: AppColors.themeGradient,
                  onTap: () {
                    // context.push(RoutesName.secureLoginDashBoard);
                    context.push(RoutesName.bottomNav);
                  },
                  child: Center(
                    child: CustomText(
                      text: 'Verify',
                      fontSize: 16,
                      color: AppColors.backgroundColor,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
