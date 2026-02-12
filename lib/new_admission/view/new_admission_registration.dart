import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';
import 'package:quodum_school_erp/widgets/custom_button.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';
import 'package:quodum_school_erp/widgets/custom_textfield.dart';

import '../../routes/routes_name.dart';

class NewAdmissionRegisterScreen extends StatefulWidget {
  const NewAdmissionRegisterScreen({super.key});

  @override
  State<NewAdmissionRegisterScreen> createState() =>
      _NewAdmissionRegisterScreenState();
}

class _NewAdmissionRegisterScreenState
    extends State<NewAdmissionRegisterScreen> {
  final TextEditingController mobileNumController = TextEditingController();
  final FocusNode mobileFocusNode = FocusNode();
  bool showError = false;

  @override
  void dispose() {
    mobileNumController.removeListener(_checkDigits);
    mobileFocusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    mobileNumController.addListener(_checkDigits);
    // Keyboard automatically open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(mobileFocusNode);
    });
  }

  // Validation function
  String? _validateMobileNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Mobile number is required";
    }
    if (value.length != 10) {
      return "Mobile number must be 10 digits";
    }
    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
      return "Enter a valid mobile number";
    }
    return null;
  }

  // Check if 10 digits reached
  void _checkDigits() {
    if (mobileNumController.text.length == 10) {
      // Unfocus keyboard when 10 digits reached
      mobileFocusNode.unfocus();
      // Trigger rebuild to show green check
      if (mounted) setState(() {});
    } else {
      // Trigger rebuild to hide green check
      if (mounted) setState(() {});
    }
  }

  void _onSubmit() {
    final error = _validateMobileNumber(mobileNumController.text);
    if (error != null) {
      setState(() {
        showError = true;
      });
    } else {
      // Valid mobile number
      print("Valid mobile: ${mobileNumController.text}");
      showOtpDialog(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Theme(
      data: Theme.of(context).copyWith(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
          leadingWidth: 70,
          titleSpacing: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 15.0, top: 0),
            child: IconButton(
              onPressed: () {
                print('Theme AppBar back button');
                context.pop();
              },
              icon: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.themeGradient,
                ),
                child: Icon(Icons.arrow_back, color: AppColors.backgroundColor),
              ),
            ),
          ),
        ),
        body: Stack(
          children: [
            // Background Image
            SizedBox(
              height: size.height,
              width: size.width,
              child: Image.asset('assets/images/doodle.png', fit: BoxFit.cover),
            ),

            // Content Centered in the Screen
            Align(
              alignment: Alignment.center,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize
                        .min, // Important: यह content को shrink-wrap करेगा
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Logo
                      Container(
                        height: 100,
                        width: 100,
                        child: Image.asset(
                          'assets/images/school_logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Title
                      CustomText(
                        text: 'Enter Your Mobile No.',
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      const SizedBox(height: 20),

                      // Mobile Number Field
                      Container(
                        decoration: BoxDecoration(
                          border: showError
                              ? null
                              : Border.all(
                                  color: AppColors.textPrimary,
                                  width: 0.5,
                                ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: CustomTextField(
                          controller: mobileNumController,
                          isPhone: true,
                          focusNode: mobileFocusNode,
                          keyboardType: TextInputType.phone,
                          hintText: 'Enter your number',
                          color: AppColors.backgroundColor,
                          prefix: CustomText(
                            text: '+91|',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                          ),
                          onChanged: (value) {
                            // Limit to 10 digits
                            if (value.length > 10) {
                              mobileNumController.text = value.substring(0, 10);
                              mobileNumController.selection =
                                  TextSelection.collapsed(offset: 10);
                            }
                            _checkDigits();
                          },
                          showError: showError,
                          validator: _validateMobileNumber,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Get OTP Button
                      SizedBox(
                        width: size.width * 0.5,
                        child: OutlinedButton(
                          onPressed: _onSubmit,
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primaryColor,
                            side: BorderSide(
                              color: AppColors.primaryColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                          ),
                          child: CustomText(
                            text: 'Get OTP',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer at the Bottom (Powered By)
            Positioned(
              left: 0,
              right: 0,
              bottom: 20,
              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: 'Powered By',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    const SizedBox(width: 5),
                    Image.asset('assets/images/qodum_logo.png', height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showOtpDialog(BuildContext context) {
    final mobileNumber = mobileNumController.text;
    final maskedNumber = mobileNumber.length > 2
        ? '${'*' * (mobileNumber.length - 2)}${mobileNumber.substring(mobileNumber.length - 2)}'
        : mobileNumber;

    showDialog(
      context: context,
      builder: (_) => OtpVerificationDialog(mobileNumber: maskedNumber),
    );
  }
}

class OtpVerificationDialog extends StatefulWidget {
  final String mobileNumber;

  const OtpVerificationDialog({super.key, required this.mobileNumber});

  @override
  State<OtpVerificationDialog> createState() => _OtpVerificationDialogState();
}

class _OtpVerificationDialogState extends State<OtpVerificationDialog> {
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
      _clearOtp();
      _startTimer();
    }
  }

  void _clearOtp() {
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
          }
          _checkAllFieldsFilled();
        },
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

    return Dialog(
      backgroundColor: AppColors.backgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomText(
                text: 'OTP Authentication',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              const SizedBox(height: 15),
              CustomText(
                text:
                    'An authentication code has been sent\nto ${widget.mobileNumber}',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),

              // OTP Fields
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

              // Continue/Verify Button
              SizedBox(
                width: double.infinity,
                child: _allFieldsFilled
                    ? CustomButton(
                        borderRadius: 5,
                        gradient: AppColors.themeGradient,
                        onTap: () {
                          Navigator.of(context).pop();
                          GoRouter.of(context).push(RoutesName.newRegistration);
                        },
                        child: Center(
                          child: CustomText(
                            text: 'Verify',
                            fontSize: 16,
                            color: AppColors.backgroundColor,
                          ),
                        ),
                      )
                    : OutlinedButton(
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
            ],
          ),
        ),
      ),
    );
  }
}
