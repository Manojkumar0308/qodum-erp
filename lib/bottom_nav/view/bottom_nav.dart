import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:quodum_school_erp/dashboard/view/secure_login_dashboard.dart';
import 'package:quodum_school_erp/fee/view/fee.dart';
import 'package:quodum_school_erp/message/view/message_screen.dart';
import 'package:quodum_school_erp/profile/view/profile_screen.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';

import '../../notifications/view/notifications.dart';
import '../../widgets/custom_text.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _currentIndex = 2;

  late final List<GlobalKey<NavigatorState>> _navigatorKeys;

  final List<Widget> _screens = const [
    ProfileScreen(),
    NotificationsScreen(),
    SecureLoginDashBoard(),
    MessageScreen(isBottomNav: true),
    FeesScreen(isBottomNav: true),
  ];

  List<Widget> _buildOffstageNavigators() {
    return List.generate(_screens.length, (index) {
      return Offstage(
        offstage: _currentIndex != index,
        child: Navigator(
          key: _navigatorKeys[index],
          onGenerateRoute: (settings) {
            return MaterialPageRoute(builder: (_) => _screens[index]);
          },
        ),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    _navigatorKeys = List.generate(
      _screens.length,
      (index) => GlobalKey<NavigatorState>(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(children: _buildOffstageNavigators()),
      bottomNavigationBar: SafeArea(child: _buildBottomNav()),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(color: AppColors.backgroundColor),
      child: SizedBox(
        height: 70,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem(LucideIcons.user, 0, "Profile"),
                  _buildNavItem(LucideIcons.bell, 1, "Notification"),
                  const SizedBox(width: 80),
                  _buildNavItem(LucideIcons.messageCircleMore, 3, "Message"),
                  _buildNavItem(LucideIcons.circleDollarSign, 4, "Fee"),
                ],
              ),
            ),

            // CENTER BUTTON
            Positioned(
              left: 0,
              right: 0,
              top: -28,
              child: GestureDetector(
                onTap: () => _onItemTapped(2),
                child: Container(
                  height: 62,
                  width: 62,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.progressBarColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/images/home_icon.png',
                      height: 28,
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

  Widget _buildNavItem(IconData icon, int index, String label) {
    bool isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? AppColors.progressBarColor : Colors.grey[600],
            ),

            const SizedBox(height: 6),

            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: isSelected ? 1.0 : 0.0,
              child: SizedBox(
                height: 14,
                child: CustomText(
                  text: label,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.progressBarColor,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    if (_currentIndex == index) {
      _navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }
}
