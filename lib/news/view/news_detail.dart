import 'package:flutter/material.dart';
import 'package:quodum_school_erp/widgets/app_network_image.dart';
import 'package:quodum_school_erp/widgets/custom_text.dart';

import '../../utils/app_colors.dart';
import '../../widgets/custom_appBar.dart';

class NewsDetail extends StatelessWidget {
  const NewsDetail({super.key, required this.newsDetail});
  final Map<String, dynamic> newsDetail;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(title: 'News Detail', borderRadius: 0, height: 130),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.themeGradient),
      ),
      bottomSheet: Container(
        height: size.height * 0.86,
        width: size.width,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: size.width,
                height: size.height * 0.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: AppNetworkImage(
                  imageUrl: newsDetail['image'],
                  width: size.width,
                  height: size.height * 0.18,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Icon(Icons.access_time, size: 12),
                          const SizedBox(width: 4),
                          Text(
                            newsDetail['time'],
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),

                      CustomText(
                        text: newsDetail['title'],
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 15),

                      CustomText(
                        text: 'Category',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: newsDetail['category'],
                        fontSize: 13,

                        color: AppColors.profilegreyText,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Posted By',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: newsDetail['postedBy'],
                        fontSize: 13,

                        color: AppColors.profilegreyText,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15),
                      CustomText(
                        text: 'Decription',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        text: newsDetail['description'],
                        fontSize: 13,
                        lineHeight: 1.4,
                        color: AppColors.profilegreyText,
                      ),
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
