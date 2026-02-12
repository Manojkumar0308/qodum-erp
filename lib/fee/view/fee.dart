import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';

import 'pay_widget.dart';
import 'receipt_widget.dart';

class FeesScreen extends StatefulWidget {
  const FeesScreen({super.key, required this.isBottomNav});
  final bool isBottomNav;
  @override
  State<FeesScreen> createState() => _FeesScreenState();
}

class _FeesScreenState extends State<FeesScreen>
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
      backgroundColor: AppColors.backgroundColor,

      appBar: CustomAppBar(
        title: 'Fee',
        showBackButton: widget.isBottomNav ? false : true,
      ),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: SafeArea(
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
                    Tab(text: "Pay"),
                    Tab(text: "Receipt"),
                    // Tab(text: "Book"),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [PayWidget(), ReceiptWidget()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class BookWidget extends StatelessWidget {
//   const BookWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Center(child: CustomText(text: 'Book Widget')),
//     );
//   }
// }
