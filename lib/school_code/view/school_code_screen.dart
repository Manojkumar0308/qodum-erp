import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../routes/routes_name.dart';
import '../../utils/app_colors.dart';
import '../../widgets/otp_inputs.dart';

class SchoolCodeScreen extends StatelessWidget {
  final int selectedIndex;
  const SchoolCodeScreen({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    print('selectedIndex value is $selectedIndex');
    // final size = MediaQuery.of(context).size;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryColor,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        extendBodyBehindAppBar: true,
        backgroundColor: AppColors.primaryColor,
        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                // height: size.height,
                // width: size.width,
                child: Image.asset(
                  'assets/images/doodle.png',
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    InkWell(
                      onTap: () => context.pop(),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryColor,
                        ),
                        child: const Icon(
                          Icons.arrow_back_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 100),
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: 'Enter School Code',
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: 30),
                            OtpInputFields(),
                            SizedBox(height: 10),

                            TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero, // remove padding
                                minimumSize:
                                    Size.zero, // remove minimum button size
                                tapTargetSize: MaterialTapTargetSize
                                    .shrinkWrap, // shrink clickable area
                              ),
                              child: CustomText(
                                text: 'Find Your School or college Code ?',
                                // decoration: TextDecoration.underline,
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                              onPressed: () {
                                context.push(RoutesName.findSchool);
                              },
                            ),
                            SizedBox(height: 40),
                            Center(
                              child: InkWell(
                                onTap: () {
                                  if (selectedIndex == 0) {
                                    context.push(RoutesName.dashBoard);
                                  } else if (selectedIndex == 1) {
                                    context.push(RoutesName.signUp);
                                  } else {
                                    context.push(RoutesName.jobList);
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.primaryColor,
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward_outlined,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: 'Powered By',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                                SizedBox(width: 5),
                                Image.asset(
                                  'assets/images/qodum_logo.png',
                                  height: 30,
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
