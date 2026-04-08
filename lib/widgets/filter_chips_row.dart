import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class FilterChipsRow extends StatelessWidget {
  const FilterChipsRow({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(labels.length, (i) {
        final sel = i == selectedIndex;
        return Padding(
          padding: EdgeInsets.only(right: i < labels.length - 1 ? 12 : 0),
          child: Material(
            color: sel ? AppColors.primary : AppColors.cardTint,
            borderRadius: BorderRadius.circular(40),
            child: InkWell(
              onTap: () => onSelected(i),
              borderRadius: BorderRadius.circular(40),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Text(
                  labels[i],
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: sel ? Colors.white : AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
