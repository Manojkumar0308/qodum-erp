import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_text.dart';
import 'login_form.dart';
import 'signup_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.screenName});
  final String? screenName;
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true; // Toggle flag
  @override
  void initState() {
    if (widget.screenName == 'signUp') {
      isLogin = false;
    } else {
      isLogin = true;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        extendBodyBehindAppBar: true,
        backgroundColor: AppColors.primaryColor,
        body: Container(
          decoration: BoxDecoration(gradient: AppColors.themeGradient),
        ),

        bottomSheet: Material(
          color: Colors.transparent,
          child: Container(
            height: size.height * 0.9,
            width: size.width,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
            ),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/qodum_logo.png',
                  height: 140,
                  width: 140,
                ),
                CustomText(
                  text: isLogin || widget.screenName == null
                      ? 'Let’s Sign You In'
                      : 'Create Account',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                const SizedBox(height: 15),
                CustomText(
                  text: isLogin
                      ? 'Welcome back, you’ve been missed!'
                      : 'Join us, create a new account!',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: 30),

                /// Toggle Form Area
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: isLogin ? LoginForm() : SignUpForm(),
                ),

                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: isLogin
                          ? "Don’t have an account ? "
                          : "Already have an account ?",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                      ),
                      onPressed: () {
                        setState(() {
                          isLogin = !isLogin; // toggle
                        });
                      },
                      child: CustomText(
                        text: isLogin ? 'Sign Up' : 'Login',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
