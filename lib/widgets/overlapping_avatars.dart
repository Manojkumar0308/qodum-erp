import 'package:flutter/material.dart';
import 'package:quodum_school_erp/utils/app_colors.dart';

class OverlappingAvatars extends StatelessWidget {
  final List<String> imageUrls; // image list

  const OverlappingAvatars({super.key, required this.imageUrls});

  @override
  Widget build(BuildContext context) {
    int totalCount = imageUrls.length;

    // Show maximum 4 images
    List<String> visibleImages = [];
    String extraCount = "";
    bool showExtraCount = false;

    if (totalCount > 5) {
      visibleImages = imageUrls.take(4).toList(); // Show first 4 images
      showExtraCount = true;
      extraCount = "5+"; // Always show "5+" if more than 4
    } else {
      visibleImages = imageUrls;
      showExtraCount = false;
    }

    return SizedBox(
      height: 35,
      child: Stack(
        children: [
          for (int i = 0; i < visibleImages.length; i++)
            Positioned(left: i * 18, child: _buildAvatar(visibleImages[i])),

          if (showExtraCount)
            Positioned(left: 4 * 18, child: _buildCountCircle(extraCount)),
        ],
      ),
    );
  }

  Widget _buildAvatar(String url) {
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,

        image: DecorationImage(image: AssetImage(url), fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildCountCircle(String count) {
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.progressBarColor,
      ),
      child: Center(
        child: Text(
          count,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
