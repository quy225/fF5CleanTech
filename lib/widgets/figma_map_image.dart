import 'package:flutter/material.dart';

import '../constants/asset_paths.dart';

/// Ảnh bản đồ export từ Figma (Ban-do-du-lich-Da-Nang…).
class FigmaMapImage extends StatelessWidget {
  const FigmaMapImage({
    super.key,
    this.borderRadius = 16,
    this.aspectRatio = 400 / 282,
  });

  final double borderRadius;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: Image.asset(
          AssetPaths.mapDanang,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFFE3F2FD),
            alignment: Alignment.center,
            child: const Icon(Icons.map, size: 48, color: Color(0xFF2196F3)),
          ),
        ),
      ),
    );
  }
}
