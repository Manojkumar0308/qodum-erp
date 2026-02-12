import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quodum_school_erp/widgets/custom_appBar.dart';

import '../../utils/app_colors.dart';
import 'circular_widget.dart';
import 'notice_widget.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(title: 'Notifications', showBackButton: false),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                SizedBox(height: 20),
                Container(
                  width: size.width * 0.9,
                  height: size.height * 0.055,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: AppColors.tabBarBg,
                  ),
                  child: TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: AppColors.profilText,
                    ),
                    labelColor: AppColors.backgroundColor,
                    unselectedLabelColor: AppColors.tabGreyTextColor,
                    tabs: const [
                      Tab(text: "Notice"),
                      Tab(text: "Circulars"),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [NoticeWidget(), CircularsWidget()],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
