import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';
import 'package:quodum_school_erp/widgets/custom_button.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../routes/routes_name.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.backgroundColor,
      ),
      body: SizedBox(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
                child: Image.asset('assets/images/signup.png'),
              ),

              CustomText(
                text: 'Welcome To',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              Image.asset(
                'assets/images/qodum_logo.png',
                height: 100,
                width: 160,
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: CustomText(
                  text: 'For an improved learning and teaching experience',
                  fontSize: 16,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  lineHeight: 1.5,
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
                child: CustomButton(
                  width: size.width,
                  borderRadius: 5,
                  gradient: AppColors.themeGradient,
                  onTap: () {
                    context.push(
                      RoutesName.login,
                      extra: {'screenName': 'signUp'},
                    );
                  },
                  child: Center(
                    child: CustomText(
                      text: 'Sign Up',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'Already have an account ?',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: 5),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      context.push(RoutesName.login);
                    },
                    child: CustomText(
                      text: 'Login',
                      fontSize: 14,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
