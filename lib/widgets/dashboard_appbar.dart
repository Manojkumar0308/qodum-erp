import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../routes/routes_name.dart';
import '../utils/app_colors.dart';
import 'custom_text.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    super.key,
    required this.image,
    required this.grade,
    required this.name,
  });

  final String image;
  final String grade;
  final String name;

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AppBar(
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      flexibleSpace: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
        child: Container(
          height: preferredSize.height,
          width: size.width,
          decoration: const BoxDecoration(
            gradient: AppColors.themeGradient,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(35),
              bottomRight: Radius.circular(35),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 10),
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.backgroundColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ClipOval(
                        child: Image.asset(
                          image.isNotEmpty
                              ? image
                              : 'assets/images/ward_profile.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: name,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.backgroundColor,
                      ),
                      const SizedBox(height: 2),
                      CustomText(
                        text: grade,
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: AppColors.backgroundColor,
                      ),
                      const SizedBox(height: 2),
                      CustomText(
                        text: 'Student',
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: AppColors.backgroundColor,
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      context.pushReplacement(RoutesName.login);
                    },
                    icon: const Icon(Icons.logout, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
