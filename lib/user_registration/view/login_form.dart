import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_checkBox.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  late final TextEditingController emailController;
  late final TextEditingController passController;
  bool obscurePassword = true;
  bool showErrors = false; // Track when to show errors

  // Manual validation functions
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Email is required";
    if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(value)) {
      return "Enter a valid email";
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Password is required";
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  // Function to validate all fields
  bool _validateForm() {
    final emailError = _validateEmail(emailController.text);
    final passwordError = _validatePassword(passController.text);

    // If any error exists, show errors and return false
    if (emailError != null || passwordError != null) {
      setState(() {
        showErrors = true;
      });
      return false;
    }
    return true;
  }

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        CustomTextField(
          keyboardType: TextInputType.emailAddress,
          controller: emailController,
          hintText: "Email Address",
          prefix: const Icon(
            Icons.email_outlined,
            color: Colors.grey,
            size: 20,
          ),
          isEmailField: true,
          validator: _validateEmail,
          showError: showErrors, // Pass the flag
        ),
        const SizedBox(height: 15),
        CustomTextField(
          controller: passController,
          hintText: "Password",
          obscureText: obscurePassword,
          prefix: const Icon(Icons.lock_outline, color: Colors.grey, size: 20),
          suffix: InkWell(
            onTap: () {
              setState(() {
                obscurePassword = !obscurePassword;
              });
            },
            child: Icon(
              obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
              size: 20,
            ),
          ),
          validator: _validatePassword,
          showError: showErrors, // Pass the flag
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 5.0),
          child: Row(
            children: [
              CustomCheckBox(value: false, onChanged: (val) {}),
              const SizedBox(width: 8),
              CustomText(
                text: 'Save me',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: CustomText(
                  text: 'Forgot Password?',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        CustomButton(
          width: size.width,
          onTap: () {
            // First validate the form
            if (_validateForm()) {
              debugPrint("✔ Form Valid — Proceed to Login");
              context.push(RoutesName.otpScreen);
            } else {
              debugPrint("✗ Form Invalid — Showing errors");
            }
          },
          borderRadius: 5,
          gradient: AppColors.themeGradient,
          child: Center(
            child: CustomText(
              text: 'Login',
              fontSize: 16,
              color: AppColors.backgroundColor,
            ),
          ),
        ),
      ],
    );
  }
}
