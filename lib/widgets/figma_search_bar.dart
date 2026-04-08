import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class FigmaSearchBar extends StatelessWidget {
  const FigmaSearchBar({
    super.key,
    this.hint = 'Tìm kiếm trạm nước,...',
    this.onCamera,
    this.onMic,
    this.controller,
  });

  final String hint;
  final VoidCallback? onCamera;
  final VoidCallback? onMic;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.cardTint,
        borderRadius: BorderRadius.circular(40),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Icon(Icons.search, color: AppColors.primary, size: 26),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                isDense: true,
                hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 16),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.black87, size: 22),
            onPressed: onCamera,
          ),
          IconButton(
            icon: const Icon(Icons.mic_none_rounded, color: Colors.black87, size: 24),
            onPressed: onMic,
          ),
        ],
      ),
    );
  }
}
