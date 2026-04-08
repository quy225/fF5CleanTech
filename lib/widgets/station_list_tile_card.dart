import 'package:flutter/material.dart';

import '../models/water_station.dart';
import '../theme/app_theme.dart';

class StationListTileCard extends StatelessWidget {
  const StationListTileCard({
    super.key,
    required this.station,
    required this.onTap,
  });

  final WaterStation station;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fee = station.free ? 'Miễn phí' : 'Có phí';
    return Material(
      color: AppColors.cardTint,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.visibility_outlined, color: AppColors.primary, size: 32),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      station.name,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black87),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      station.addressLine,
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${station.distanceKm} Km - $fee',
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              _StarRow(rating: station.rating),
            ],
          ),
        ),
      ),
    );
  }
}

class _StarRow extends StatelessWidget {
  const _StarRow({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final full = rating.floor();
    final half = (rating - full) >= 0.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < full; i++)
          const Icon(Icons.star, size: 14, color: AppColors.starYellow),
        if (half)
          const Icon(Icons.star_half, size: 14, color: AppColors.starYellow),
        for (var i = 0; i < (5 - full - (half ? 1 : 0)); i++)
          Icon(Icons.star_border, size: 14, color: Colors.grey.shade400),
      ],
    );
  }
}
