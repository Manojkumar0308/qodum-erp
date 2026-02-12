// widgets/custom_app_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_colors.dart';
import './custom_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final double? height;
  final double borderRadius;
  final bool centerTitle;
  final Widget? leading;
  final Color? titleColor;
  final double? titleSize;
  final FontWeight? titleWeight;
  final bool showShadow;
  final Gradient? gradient;
  final bool extendBodyBehind;
  final bool isChat;
  final Widget? leadingImage;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.onBackPressed,
    this.actions,
    this.height = 80,
    this.borderRadius = 30,
    this.centerTitle = true,
    this.leading,
    this.titleColor = Colors.white,
    this.titleSize = 18,
    this.titleWeight = FontWeight.w600,
    this.showShadow = true,
    this.gradient,
    this.extendBodyBehind = false,
    this.isChat = false,
    this.leadingImage,
  });

  @override
  Size get preferredSize => Size.fromHeight(height!);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.themeGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(borderRadius),
          bottomRight: Radius.circular(borderRadius),
        ),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
        ),
        leadingWidth: leading != null ? null : 70,
        titleSpacing: 0,
        leading:
            leading ??
            (showBackButton
                ? Padding(
                    padding: EdgeInsets.only(left: 10.0, top: isChat ? 22 : 25),
                    child: IconButton(
                      onPressed: onBackPressed ?? () => Navigator.pop(context),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  )
                : null),
        centerTitle: isChat ? false : centerTitle,
        title: Padding(
          padding: EdgeInsets.only(top: isChat ? 25 : 30.0),
          child: isChat
              ? Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.profileDivider,
                          border: Border.all(color: Colors.white),
                        ),
                        child: leadingImage,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: CustomText(
                        text: title,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        color: AppColors.backgroundColor,
                      ),
                    ),
                  ],
                )
              : CustomText(
                  text: title,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.backgroundColor,
                ),
        ),
        actions: actions,
      ),
    );
  }
}
