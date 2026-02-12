import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_text.dart';

final List<Map<String, dynamic>> routesData = [
  {
    "routeName": "Route 1 - City Center",
    "places": [
      "School",
      "Bus Stand",
      "City Center",
      "Clock Tower",
      "Railway Station",
    ],
  },
  {
    "routeName": "Route 2 - North Zone",
    "places": [
      "School",
      "Green Park",
      "Mall Road",
      "North Square",
      "Old Bridge",
      "Telibagh",
      "Sadar",
      "Hazratganj",
      "AminaBad",
    ],
  },
  {
    "routeName": "Route 3 - South Zone",
    "places": [
      "School",
      "Ring Road",
      "Metro Station",
      "South Market",
      "Lake View",
    ],
  },
  {
    "routeName": "Route 4 - East Express",
    "places": [
      "School",
      "East Gate",
      "Technology Park",
      "Hospital",
      "University Campus",
      "Sports Complex",
    ],
  },
  {
    "routeName": "Route 5 - West Corridor",
    "places": [
      "School",
      "West End",
      "Shopping Mall",
      "Temple",
      "Garden Plaza",
      "Airport Road",
    ],
  },
  {
    "routeName": "Route 6 - Downtown",
    "places": [
      "School",
      "Central Plaza",
      "Business District",
      "Hotel Zone",
      "Convention Center",
    ],
  },
  {
    "routeName": "Route 7 - Residential Area",
    "places": [
      "School",
      "Palm Heights",
      "Rose Garden",
      "Sunset View",
      "Valley Apartments",
      "Hill Station",
    ],
  },
  {
    "routeName": "Route 8 - Industrial Zone",
    "places": [
      "School",
      "Factory Area",
      "Warehouse District",
      "Logistics Hub",
      "Export Center",
    ],
  },
  {
    "routeName": "Route 9 - Suburban Link",
    "places": [
      "School",
      "Highway Junction",
      "Farmhouse Area",
      "Village Square",
      "Orchard Point",
      "River Bank",
    ],
  },
  {
    "routeName": "Route 10 - Coastal Road",
    "places": [
      "School",
      "Beach Front",
      "Marine Drive",
      "Lighthouse",
      "Harbor View",
      "Seaside Market",
    ],
  },
  {
    "routeName": "Route 11 - Heritage Circuit",
    "places": [
      "School",
      "Old Fort",
      "Museum Street",
      "Heritage Park",
      "Ancient Temple",
      "Cultural Center",
    ],
  },
  {
    "routeName": "Route 12 - Tech Valley",
    "places": [
      "School",
      "IT Park",
      "Innovation Hub",
      "Research Center",
      "Science City",
      "Cyber Plaza",
    ],
  },
];

class BusRouteScreen extends StatefulWidget {
  const BusRouteScreen({super.key});

  @override
  State<BusRouteScreen> createState() => _BusRouteScreenState();
}

class _BusRouteScreenState extends State<BusRouteScreen>
    with TickerProviderStateMixin {
  int selectedRouteIndex = 0;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  List<String> allPlaces = [];
  List<int> filteredRouteIndexes = [];

  @override
  void initState() {
    super.initState();

    filteredRouteIndexes = List.generate(routesData.length, (index) => index);

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 0.0,
    ).animate(_progressController);

    _loadRoute(0);
  }

  void _loadRoute(int index) {
    setState(() {
      selectedRouteIndex = index;
      allPlaces = List<String>.from(routesData[index]['places']);
    });

    _progressController.stop();
    _progressController.dispose();

    _progressController = AnimationController(
      vsync: this,
      duration: Duration(seconds: allPlaces.length * 2),
    );

    _progressAnimation =
        Tween<double>(
          begin: 0.0,
          end: (allPlaces.length - 1).toDouble(),
        ).animate(
          CurvedAnimation(parent: _progressController, curve: Curves.linear),
        );

    _progressAnimation.addListener(() {
      if (_scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double progress = _progressAnimation.value / (allPlaces.length - 1);
        _scrollController.jumpTo(maxScroll * progress);
      }
    });

    _progressController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _showRouteSelector() {
    _searchController.clear();
    filteredRouteIndexes = List.generate(routesData.length, (index) => index);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.7,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: 'Select Route',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        CustomText(
                          text: '${filteredRouteIndexes.length} routes',
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: _searchController,
                      autofocus: false,
                      decoration: InputDecoration(
                        hintText: 'Search route...',
                        hintStyle: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 14,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(
                                  Icons.clear,
                                  color: Colors.grey,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  setModalState(() {
                                    filteredRouteIndexes = List.generate(
                                      routesData.length,
                                      (index) => index,
                                    );
                                  });
                                  FocusScope.of(context).unfocus();
                                },
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.primaryColor,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      textInputAction: TextInputAction.search,
                      onChanged: (value) {
                        setModalState(() {
                          if (value.isEmpty) {
                            filteredRouteIndexes = List.generate(
                              routesData.length,
                              (index) => index,
                            );
                          } else {
                            filteredRouteIndexes = [];
                            for (int i = 0; i < routesData.length; i++) {
                              if (routesData[i]['routeName']
                                  .toString()
                                  .toLowerCase()
                                  .contains(value.toLowerCase())) {
                                filteredRouteIndexes.add(i);
                              }
                            }
                          }
                        });
                      },
                      onSubmitted: (_) => FocusScope.of(context).unfocus(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: filteredRouteIndexes.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search_off,
                                  size: 64,
                                  color: Colors.grey.shade300,
                                ),
                                const SizedBox(height: 16),
                                CustomText(
                                  text: 'No routes found',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey.shade600,
                                ),
                                const SizedBox(height: 8),
                                CustomText(
                                  text: 'Try a different search term',
                                  fontSize: 12,
                                  color: Colors.grey.shade400,
                                ),
                              ],
                            ),
                          )
                        : SafeArea(
                            child: ListView.separated(
                              shrinkWrap: true,
                              itemCount: filteredRouteIndexes.length,
                              padding: const EdgeInsets.only(bottom: 20),
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, i) {
                                final index = filteredRouteIndexes[i];
                                final isSelected = index == selectedRouteIndex;

                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () {
                                        FocusScope.of(context).unfocus();
                                        Navigator.pop(context);
                                        Future.delayed(
                                          const Duration(milliseconds: 300),
                                          () {
                                            _loadRoute(index);
                                          },
                                        );
                                      },
                                      borderRadius: BorderRadius.circular(10),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10.0,
                                        ),
                                        child: Container(
                                          width: MediaQuery.of(
                                            context,
                                          ).size.width,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 2,
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 40,
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  gradient: isSelected
                                                      ? AppColors.themeGradient
                                                      : null,
                                                  color: isSelected
                                                      ? null
                                                      : Colors.grey.shade200,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Center(
                                                  child: Icon(
                                                    Icons
                                                        .directions_bus_rounded,
                                                    color: isSelected
                                                        ? Colors.white
                                                        : Colors.grey.shade600,
                                                    size: 22,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                      text:
                                                          routesData[index]['routeName'],
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: isSelected
                                                          ? AppColors
                                                                .primaryColor
                                                          : AppColors
                                                                .textPrimary,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Row(
                                                      children: [
                                                        Icon(
                                                          Icons
                                                              .location_on_outlined,
                                                          size: 12,
                                                          color: Colors
                                                              .grey
                                                              .shade600,
                                                        ),
                                                        const SizedBox(
                                                          width: 4,
                                                        ),
                                                        CustomText(
                                                          text:
                                                              '${routesData[index]['places'].length} stops',
                                                          fontSize: 12,
                                                          color: Colors
                                                              .grey
                                                              .shade600,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (isSelected)
                                                Container(
                                                  padding: const EdgeInsets.all(
                                                    3,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        AppColors.primaryColor,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: const Icon(
                                                    Icons.check,
                                                    color: Colors.white,
                                                    size: 16,
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                    return Divider();
                                  },
                            ),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: CustomAppBar(title: 'Bus stoppage'),
        body: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/doodle.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: GestureDetector(
                    onTap: _showRouteSelector,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.route,
                            color: AppColors.primaryColor,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CustomText(
                              text: routesData[selectedRouteIndex]['routeName'],
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.grey.shade600,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: AnimatedBuilder(
                    animation: _progressAnimation,
                    builder: (context, child) {
                      double progress = _progressAnimation.value;

                      return ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        itemCount: allPlaces.length,
                        itemBuilder: (context, index) {
                          final isLeft = index % 2 == 0;
                          bool isVisible = index <= progress;
                          double itemProgress = (progress - index).clamp(
                            0.0,
                            1.0,
                          );

                          // Check if bus should appear in THIS item
                          bool showBusHere =
                              progress >= index && progress < index + 1;
                          double busProgressInThisItem = showBusHere
                              ? (progress - index)
                              : 0.0;

                          return SizedBox(
                            height: 80,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                // CENTER STEPPER
                                Positioned(
                                  left: size.width / 2 - 20,
                                  top: 0,
                                  child: SizedBox(
                                    width: 40,
                                    child: _stepNode(
                                      index,
                                      isVisible,
                                      itemProgress,
                                      allPlaces.length,
                                    ),
                                  ),
                                ),

                                // BUS - with smooth transition between items
                                if (showBusHere)
                                  Positioned(
                                    left: size.width / 2 - 17.5,
                                    top:
                                        busProgressInThisItem * 80 -
                                        8, // Full item height (80) minus offset
                                    child: Image.asset(
                                      'assets/images/school-bus.png',
                                      height: 35,
                                      width: 35,
                                    ),
                                  ),

                                // LEFT TEXT
                                if (isLeft)
                                  Positioned(
                                    left: 20,
                                    right: size.width / 2 + 30,
                                    top: -10,
                                    child: _placeTextContainer(
                                      allPlaces[index],
                                      isVisible,
                                      itemProgress,
                                      true,
                                    ),
                                  ),
                                // RIGHT TEXT
                                if (!isLeft)
                                  Positioned(
                                    left: size.width / 2 + 30,
                                    right: 20,
                                    top: -10,
                                    child: _placeTextContainer(
                                      allPlaces[index],
                                      isVisible,
                                      itemProgress,
                                      false,
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepNode(
    int index,
    bool isVisible,
    double progress,
    int totalPlaces,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        AnimatedScale(
          scale: isVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: isVisible ? Colors.red : Colors.grey.shade300,
              shape: BoxShape.circle,
              boxShadow: isVisible
                  ? [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.5),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
          ),
        ),
        if (index != totalPlaces - 1)
          ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: progress.clamp(0.0, 1.0),
              child: Container(width: 2, height: 64, color: Colors.blue),
            ),
          ),
      ],
    );
  }

  Widget _placeTextContainer(
    String text,
    bool isVisible,
    double progress,
    bool isLeft,
  ) {
    return Center(
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 400),
        opacity: isVisible ? 1.0 : 0.0,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 400),
          scale: isVisible ? 1.0 : 0.8,
          curve: Curves.easeOut,
          child: Container(
            height: 35,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: AppColors.themeGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: CustomText(
                text: text,
                textAlign: TextAlign.center,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
