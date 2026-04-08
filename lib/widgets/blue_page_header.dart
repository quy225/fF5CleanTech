import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Header xanh bo góc dưới giống Figma (Water-view).
class BluePageHeader extends StatelessWidget {
  const BluePageHeader({
    super.key,
    required this.title,
    this.leading,
  });

  final String title;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      padding: EdgeInsets.fromLTRB(4, top + 8, 4, 20),
      child: SizedBox(
        height: 44,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (leading != null) Align(alignment: Alignment.centerLeft, child: leading),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                shadows: [Shadow(offset: Offset(0, 4), blurRadius: 4, color: Color(0x40000000))],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
