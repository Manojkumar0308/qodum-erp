import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:quodum_school_erp/routes/routes_name.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/new_admission_menu_card.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen>
    with SingleTickerProviderStateMixin {
  final List<Map<String, String>> cardData = [
    {'image': 'assets/images/job_opening.png', 'text': 'Admission Procedure'},
    {
      'image': 'assets/images/new_reg.png',
      'text': 'Registration for Admission',
    },
    {
      'image': 'assets/images/track_application.png',
      'text': 'Track The Application',
    },
    {
      'image': 'assets/images/download_admit_card.png',
      'text': 'Download Admit Card',
    },
    {'image': 'assets/images/result.png', 'text': 'Result'},
    {'image': 'assets/images/bus_stoppage.png', 'text': 'Bus Stoppage'},
  ];

  // Banner images URLs
  final List<String> bannerImages = [
    'https://picsum.photos/800/400?random=1',
    'https://picsum.photos/800/400?random=2',
    'https://picsum.photos/800/400?random=3',
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;
  late AnimationController _cardsAnimationController;
  late Animation<double> _cardsFadeAnimation;
  List<Animation<double>> _staggeredAnimations = [];

  @override
  void initState() {
    super.initState();
    // Auto slide banners
    _startAutoSlide();

    // Initialize animation controller for cards
    _cardsAnimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    // Main fade animation for cards container
    _cardsFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _cardsAnimationController,
        curve: Curves.easeOutCubic,
      ),
    );

    // Create staggered animations for each card
    for (int i = 0; i < cardData.length; i++) {
      final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _cardsAnimationController,
          curve: Interval(
            0.1 + (i * 0.1), // Start time increases for each card
            1.0,
            curve: Curves.easeOut,
          ),
        ),
      );
      _staggeredAnimations.add(animation);
    }

    // Start animation after a delay
    Future.delayed(Duration(milliseconds: 500), () {
      if (mounted) {
        _cardsAnimationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    _cardsAnimationController.dispose();
    super.dispose();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_currentPage < bannerImages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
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
          child: Stack(
            children: [
              // Banner Slider
              Positioned(
                top: 50,
                left: 15,
                right: 15,
                child: Container(
                  height: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      // BoxShadow(
                      //   color: Colors.black.withOpacity(0.2),
                      //   blurRadius: 10,
                      //   offset: const Offset(0, 4),
                      // ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Banner Images
                      Container(
                        height: 170,
                        width: size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: bannerImages.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentPage = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.network(
                                bannerImages[index],
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          value:
                                              loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) {
                                  return SizedBox.shrink();
                                },
                              ),
                            );
                          },
                        ),
                      ),

                      // Back Button (in Stack for overlay effect)
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.themeGradient,
                          ),
                          child: IconButton(
                            onPressed: () {
                              context.pop();
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),

                      // Page Indicator
                      Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            bannerImages.length,
                            (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _currentPage == index
                                    ? AppColors.primaryColor
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        bottomSheet: Material(
          color: Colors.transparent,
          child: Container(
            height: size.height * 0.7,
            width: size.width,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    FadeTransition(
                      opacity: _cardsFadeAnimation,
                      child: SlideTransition(
                        position:
                            Tween<Offset>(
                              begin: Offset(0, -0.3),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: _cardsAnimationController,
                                curve: Curves.easeOutCubic,
                              ),
                            ),
                        child: CustomText(
                          text: 'Actions',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 15,
                      ),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 15,
                              childAspectRatio: 0.85,
                            ),
                        itemCount: cardData.length,
                        itemBuilder: (context, index) {
                          return AnimatedBuilder(
                            animation: _staggeredAnimations[index],
                            builder: (context, child) {
                              return Opacity(
                                opacity: _staggeredAnimations[index].value,
                                child: Transform.translate(
                                  offset: Offset(
                                    0,
                                    30 *
                                        (1 - _staggeredAnimations[index].value),
                                  ),
                                  child: child,
                                ),
                              );
                            },
                            child: GestureDetector(
                              onTap: () {
                                if (index == 0) {
                                  context.push(RoutesName.admsnProcedure);
                                } else if (index == 1) {
                                  context.push(RoutesName.newAdmissionRegister);
                                } else if (index == 2) {
                                  context.push(RoutesName.trackApplication);
                                } else if (index == 3) {
                                  context.push(RoutesName.admitCardScreen);
                                } else if (index == 4) {
                                  context.push(RoutesName.admissionResult);
                                } else if (index == 5) {
                                  context.push(RoutesName.busStoppage);
                                } else {
                                  print('No condition matched to navigate ');
                                }
                              },
                              child: NewAdmissionMenuCards(
                                image: cardData[index]['image']!,
                                text: cardData[index]['text']!,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),
                    FadeTransition(
                      opacity: _cardsFadeAnimation,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 50,
                            width: 50,
                            child: Image.asset(
                              'assets/images/qodum_logo.png',
                              fit: BoxFit.fill,
                            ),
                          ),
                          const SizedBox(height: 10),
                          CustomText(
                            text: 'The Pillar Public School',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                          ),
                          const SizedBox(height: 5),
                          CustomText(
                            text: 'Admission Helpline: 7355378251',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(height: 5),
                          CustomText(
                            text: 'Email: wecare@gmail.com',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
