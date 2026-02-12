import 'package:flutter/material.dart';

class ListTileWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? code;
  final Widget? imageWidget; // Optional image widget
  final String? imageAsset; // Optional asset path (for backward compatibility)
  final double imageSize;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final bool showDivider;

  const ListTileWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.code,
    this.imageWidget,
    this.imageAsset,
    this.imageSize = 48,
    this.onTap,
    this.padding = const EdgeInsets.all(12),
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          border: showDivider
              ? Border(bottom: BorderSide(color: Colors.grey.shade200))
              : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image/Icon section
            if (imageWidget != null || imageAsset != null)
              _buildImageSection(context),

            if (imageWidget != null || imageAsset != null)
              const SizedBox(width: 12),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Subtitle if provided
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),

                  // Code if provided (with fallback to subtitle format)
                  if (code != null && subtitle == null)
                    Text(
                      'Code: $code',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context) {
    if (imageWidget != null) {
      return SizedBox(width: imageSize, height: imageSize, child: imageWidget);
    } else if (imageAsset != null) {
      return CircleAvatar(
        radius: imageSize / 2,
        backgroundColor: Colors.grey.shade200,
        child: ClipOval(
          child: Image.asset(
            imageAsset!,
            width: imageSize * 0.8,
            height: imageSize * 0.8,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.school,
                size: imageSize * 0.6,
                color: Colors.grey.shade500,
              );
            },
          ),
        ),
      );
    }

    // Fallback icon if no image provided
    return CircleAvatar(
      radius: imageSize / 2,
      backgroundColor: Colors.grey.shade200,
      child: Icon(
        Icons.school,
        size: imageSize * 0.6,
        color: Colors.grey.shade500,
      ),
    );
  }
}
