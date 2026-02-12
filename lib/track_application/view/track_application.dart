import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/routes/routes_name.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_textfield.dart';

class TrackApplicationScreen extends StatefulWidget {
  const TrackApplicationScreen({super.key});

  @override
  State<TrackApplicationScreen> createState() => _TrackApplicationScreenState();
}

class _TrackApplicationScreenState extends State<TrackApplicationScreen> {
  final TextEditingController regNumController = TextEditingController();
  final FocusNode regFocusNode = FocusNode();
  bool showError = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    // Keyboard automatically open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(regFocusNode);
    });
  }

  @override
  void dispose() {
    regFocusNode.dispose();
    super.dispose();
  }

  String? _regValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Registration number cannot be empty";
    }
    if (value.length < 6) {
      return "Enter valid registration number";
    }
    return null; // Valid input
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark, // ✅ Dark icons (black)
        statusBarBrightness: Brightness.light, // ✅ Light status bar
        // systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark, // ✅ AppBar के लिए भी
            statusBarBrightness: Brightness.light,
          ),
          backgroundColor: Colors.transparent,
          leadingWidth: 70, // ✅ Set fixed width for leading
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
            SizedBox(
              height: size.height,
              width: size.width,
              child: Image.asset('assets/images/doodle.png', fit: BoxFit.cover),
            ),

            SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: size.height),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: size.height * 0.10),
                                Center(
                                  child: SizedBox(
                                    height: 100,
                                    width: 100,
                                    child: Image.asset(
                                      'assets/images/school_logo.png',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                const SizedBox(height: 20),
                                CustomText(
                                  text: 'Enter Your Registration No.',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textPrimary,
                                ),
                                const SizedBox(height: 20),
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
                                    controller: regNumController,

                                    focusNode: regFocusNode,
                                    keyboardType: TextInputType.phone,
                                    hintText: 'Enter your registration no.',
                                    color: AppColors.backgroundColor,

                                    showError: showError,

                                    validator: _regValidator,
                                  ),
                                ),
                                const SizedBox(height: 30),
                                SizedBox(
                                  width: size.width * 0.5,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        print("Proceed to next page");
                                        context.push(
                                          RoutesName.applicationStatus,
                                        );
                                      } else {}
                                    },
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
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 13,
                                      ),
                                    ),
                                    child: CustomText(
                                      text: 'Search',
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
                        SafeArea(
                          child: Row(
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
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
