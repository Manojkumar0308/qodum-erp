import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../utils/app_colors.dart';
import '../../utils/methods/open_ward.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<Map<String, dynamic>> students = [
    {'name': 'Rahul Sharma', 'class': '12-A'},
    {'name': 'Ananya Singh', 'class': '5-B'},
    {'name': 'Aarav Verma', 'class': '8-A'},
    {'name': 'Diya Patel', 'class': '4-C'},
  ];
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.backgroundColor,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Stack(
          alignment: AlignmentDirectional.topStart,
          children: [
            Container(
              decoration: BoxDecoration(color: AppColors.backgroundColor),
              height: size.height,
              width: size.width,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Image.asset(
                      'assets/images/profile_bg-1.png',
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                  Expanded(
                    child: Image.asset(
                      'assets/images/profile_bg-3.png',
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                  Expanded(
                    child: Image.asset(
                      'assets/images/profile_bg-2.png',
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 20,
              top: 45,
              child: InkWell(
                onTap: () {
                  print('info clicked');
                  openWardBottomSheet(context, students);
                  // showDialog(
                  //   context: context,
                  //   barrierDismissible: true,
                  //   builder: (context) {
                  //     return Dialog(
                  //       backgroundColor: Colors.transparent,
                  //       insetPadding: EdgeInsets.zero,
                  //       child: Center(
                  //         child: Container(
                  //           width: 320,
                  //           decoration: BoxDecoration(
                  //             color: Colors.white,
                  //             borderRadius: BorderRadius.circular(24),
                  //           ),
                  //           child: Column(
                  //             mainAxisSize: MainAxisSize.min,
                  //             children: [
                  //               // ---------------- HEADER ----------------
                  //               Container(
                  //                 width: double.infinity,
                  //                 padding: EdgeInsets.symmetric(
                  //                   vertical: 18,
                  //                   horizontal: 16,
                  //                 ),
                  //                 decoration: BoxDecoration(
                  //                   gradient: AppColors.themeGradient,
                  //                   borderRadius: BorderRadius.vertical(
                  //                     top: Radius.circular(24),
                  //                   ),
                  //                 ),
                  //                 child: Row(
                  //                   mainAxisAlignment: MainAxisAlignment.center,
                  //                   children: [
                  //                     Expanded(
                  //                       child: Center(
                  //                         child: Padding(
                  //                           padding: const EdgeInsets.only(
                  //                             left: 10.0,
                  //                           ),
                  //                           child: CustomText(
                  //                             text: "More Information",

                  //                             fontSize: 16,
                  //                             fontWeight: FontWeight.w600,
                  //                             color: Colors.white,
                  //                           ),
                  //                         ),
                  //                       ),
                  //                     ),

                  //                     GestureDetector(
                  //                       onTap: () => Navigator.pop(context),
                  //                       child: Icon(
                  //                         Icons.close,
                  //                         color: Colors.white,
                  //                         size: 22,
                  //                       ),
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ),

                  //               Padding(
                  //                 padding: EdgeInsets.symmetric(
                  //                   horizontal: 20,
                  //                   vertical: 12,
                  //                 ),
                  //                 child: Column(
                  //                   crossAxisAlignment:
                  //                       CrossAxisAlignment.start,
                  //                   children: [
                  //                     Row(
                  //                       children: [
                  //                         SvgPicture.asset(
                  //                           "assets/images/ph_user-switch-fill.svg",
                  //                           height: 20,
                  //                         ),
                  //                         SizedBox(width: 12),
                  //                         CustomText(
                  //                           text: "Switch Account",

                  //                           fontSize: 14,
                  //                           fontWeight: FontWeight.w500,
                  //                           color: AppColors.profilegreyText,
                  //                         ),
                  //                       ],
                  //                     ),
                  //                     SizedBox(height: 8),
                  //                     Divider(color: AppColors.profileDivider),

                  //                     SizedBox(height: 8),
                  //                     Row(
                  //                       children: [
                  //                         SvgPicture.asset(
                  //                           "assets/images/icon-park-solid_add-one.svg",
                  //                           height: 20,
                  //                         ),
                  //                         SizedBox(width: 12),
                  //                         CustomText(
                  //                           text: "Add Another Account",

                  //                           fontSize: 14,
                  //                           fontWeight: FontWeight.w500,
                  //                           color: AppColors.profilegreyText,
                  //                         ),
                  //                       ],
                  //                     ),
                  //                     SizedBox(height: 8),
                  //                     Divider(color: AppColors.profileDivider),

                  //                     SizedBox(height: 8),
                  //                     Row(
                  //                       children: [
                  //                         SvgPicture.asset(
                  //                           "assets/images/majesticons_logout-half-circle-line.svg",
                  //                           height: 20,
                  //                         ),
                  //                         SizedBox(width: 12),
                  //                         CustomText(
                  //                           text: "Log Out",

                  //                           fontSize: 14,
                  //                           fontWeight: FontWeight.w500,
                  //                           color: AppColors.profilegreyText,
                  //                         ),
                  //                       ],
                  //                     ),
                  //                     SizedBox(height: 8),
                  //                   ],
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // );
                },
                child: Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.tabBarBg.withOpacity(0.3),
                  ),

                  child: Center(
                    child: Image.asset('assets/images/ep_info-filled.png'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: size.height * 0.6,
            width: size.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColors.backgroundColor,
            ),
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Danilla  Mohamed',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 8),
                    Container(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.person,
                                color: AppColors.profilegreyText,
                                size: 16,
                              ),
                              SizedBox(width: 5),
                              CustomText(
                                text: 'Parent',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.profilegreyText,
                              ),
                              SizedBox(width: 10),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: AppColors.profilText.withOpacity(0.19),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 15,
                                    right: 15,
                                    top: 4,
                                    bottom: 4,
                                  ),
                                  child: Center(
                                    child: CustomText(
                                      text: '@PR0362',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.profilText,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 16,
                                color: AppColors.profilegreyText,
                              ),
                              SizedBox(width: 5),
                              CustomText(
                                text: 'Egypt - Mansoura',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.profilegreyText,
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.call,
                                size: 15,
                                color: AppColors.profilegreyText,
                              ),
                              SizedBox(width: 5),
                              CustomText(
                                text: '+911112778919',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.profilegreyText,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Divider(color: AppColors.profileDivider),
                    SizedBox(height: 10),
                    ProfileDetailCard(),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 30,
            top: -35,
            child: Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.backgroundColor,
              ),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/ward_profile.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileDetailCard extends StatelessWidget {
  const ProfileDetailCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            child: Container(
              decoration: BoxDecoration(color: AppColors.profilCardColor),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: Center(
                  child: CustomText(
                    text: "Ward's Details",
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: AppColors.profilText,
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Image.asset(
                          'assets/images/ward_profile.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 10),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CustomText(
                                text: 'Name: ',
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textPrimary,
                              ),
                              CustomText(
                                text: 'Danilla Mohamed',
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: AppColors.profilegreyText,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              CustomText(
                                text: 'DOB: ',
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textPrimary,
                              ),
                              CustomText(
                                text: '05.Jan.2009',
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: AppColors.profilegreyText,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      CustomText(
                        text: 'Class: ',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      CustomText(
                        text: '11-C',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.profilegreyText,
                      ),
                      Spacer(),
                      CustomText(
                        text: 'Roll No: ',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      CustomText(
                        text: '20',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.profilegreyText,
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      CustomText(
                        text: 'Admission No: ',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      CustomText(
                        text: '5326',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.profilegreyText,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      CustomText(
                        text: 'Blood Group: ',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      CustomText(
                        text: 'O+',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.profilegreyText,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      CustomText(
                        text: 'House: ',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      SizedBox(
                        child: CustomText(
                          text: 'Mansoura',
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.profilegreyText,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      CustomText(
                        text: 'Aadhar Card No: ',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      CustomText(
                        text: '855710505543',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.profilegreyText,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      CustomText(
                        text: 'Permanent Education Info: ',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      CustomText(
                        text: '123456789',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.profilegreyText,
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
