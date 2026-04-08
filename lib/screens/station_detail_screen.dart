import 'package:flutter/material.dart';

import '../models/water_station.dart';
import '../navigation/figma_transitions.dart';
import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import '../widgets/figma_map_image.dart';
import 'quick_rating_screen.dart';
import 'water_metrics_screen.dart';

class StationDetailScreen extends StatelessWidget {
  const StationDetailScreen({super.key, required this.station});

  final WaterStation station;

  @override
  Widget build(BuildContext context) {
    final stars = station.rating.floor();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Chi tiết trạm nước',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              children: [
                const FigmaMapImage(borderRadius: 24, aspectRatio: 331 / 192),
                const SizedBox(height: 16),
                Text(
                  station.name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    _Tag(text: station.free ? 'Miễn phí' : 'Có phí'),
                    if (station.open247) const _Tag(text: 'Hoạt động 24/7'),
                  ],
                ),
                const SizedBox(height: 16),
                _InfoRow(label: 'Địa chỉ:', value: station.addressLine),
                _InfoRow(label: 'Khoảng cách:', value: '${station.distanceKm} Km kể từ vị trí của bạn'),
                _InfoRow(label: 'Chất lượng nguồn nước:', value: station.qualityLabel),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Đánh giá:', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                    const SizedBox(width: 8),
                    Row(
                      children: [
                        for (var i = 0; i < stars; i++)
                          const Icon(Icons.star, size: 16, color: AppColors.starYellow),
                        const SizedBox(width: 6),
                        Text(
                          '(${station.rating.toStringAsFixed(1)})',
                          style: const TextStyle(color: AppColors.starYellow, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.navigation_outlined, color: Colors.white),
                    label: const Text('Chỉ đường', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.primary, width: 2),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          context.pushFigma(const QuickRatingScreen());
                        },
                        child: const Text('Đánh giá', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.primary, width: 2),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          context.pushFigma(WaterMetricsScreen(stationName: station.name));
                        },
                        child: const Text(
                          'Kiểm tra nguồn nước',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.cardTint,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Text(
        text,
        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 11),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.35),
          children: [
            TextSpan(text: label, style: const TextStyle(fontWeight: FontWeight.w500)),
            const TextSpan(text: ' '),
            TextSpan(text: value, style: const TextStyle(color: AppColors.textMuted, fontWeight: FontWeight.w400)),
          ],
        ),
      ),
    );
  }
}
