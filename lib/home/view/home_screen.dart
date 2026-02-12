import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/routes/routes_name.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int selectedIndex = -1;

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(1.5, 0),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart));

    Future.delayed(Duration(milliseconds: 600), () {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final List<Map<String, String>> options = [
    {
      "title": "NEW ADMISSION",
      "desc":
          "Apply to get admission at the school for a new academic session!",
      "icon": "assets/images/new_admission.png",
    },
    {
      "title": "SECURE LOGIN",
      "desc": "Select to login with your school or college code!",
      "icon": "assets/images/secure_login.png",
    },
    {
      "title": "JOB OPENINGS",
      "desc": "Search for relevant jobs and apply for jobs today!",
      "icon": "assets/images/job_opening.png",
    },
    // {"title": "TEACHER LOGIN", "desc": "Login for teacher panel"},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
              SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: SizedBox(
                  height: size.height,
                  width: size.width,
                  child: Image.asset(
                    'assets/images/doodle.png',
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: SlideTransition(
                  position: _slideAnimation,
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
                      SizedBox(height: 60),
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: CustomText(
                          text: 'Continue as:',
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 20),

                      /// LIST VIEW
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: ListView.separated(
                          itemCount: options.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return OptionHomeScreen(
                              text: options[index]["title"]!,
                              descText: options[index]["desc"]!,
                              isSelected: selectedIndex == index,
                              onSelect: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              icon: Padding(
                                padding: index == 0
                                    ? EdgeInsets.zero
                                    : index == 1
                                    ? EdgeInsets.symmetric(
                                        horizontal: 22,
                                        vertical: 5,
                                      )
                                    : const EdgeInsets.symmetric(
                                        horizontal: 20.0,
                                      ),
                                child: Image.asset(
                                  options[index]['icon']!,
                                  height: 20,
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 10),
                        ),
                      ),
                      Spacer(),
                      Center(
                        child: InkWell(
                          onTap: () {
                            if (selectedIndex == -1) {
                              Fluttertoast.showToast(
                                msg: 'Please select the option',
                              );
                            } else {
                              context.push(
                                RoutesName.schoolCodePage,
                                extra: {"selectedIndex": selectedIndex},
                              );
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
                      SizedBox(height: 30),
                    ],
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

class OptionHomeScreen extends StatelessWidget {
  final String text;
  final String descText;
  final bool isSelected;
  final VoidCallback onSelect;
  final Widget icon;
  const OptionHomeScreen({
    super.key,
    required this.text,
    required this.descText,
    required this.isSelected,
    required this.onSelect,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelect,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border: Border.all(color: Colors.grey.shade300, width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0, right: 15),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade300,
                  ),
                  child: icon,
                ),
              ),
              SizedBox(width: 5),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: text,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                        Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                          color: isSelected
                              ? Colors.green
                              : AppColors.textPrimary,
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    CustomText(
                      text: descText,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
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
