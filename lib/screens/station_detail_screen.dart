import 'package:flutter/material.dart';

import '../models/water_station.dart';
import '../navigation/figma_transitions.dart';
import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import '../widgets/figma_map_image.dart';
import 'quick_rating_screen.dart';
import 'water_metrics_screen.dart';

class StationDetailScreen extends StatefulWidget {
  const StationDetailScreen({super.key, required this.station});

  final WaterStation station;

  @override
  State<StationDetailScreen> createState() => _StationDetailScreenState();
}

class _StationDetailScreenState extends State<StationDetailScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fakeLoad();
  }

  Future<void> _fakeLoad() async {
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => isLoading = false);
  }

  Future<void> _handleNavigate() async {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Đang tìm đường...")));

    await Future.delayed(const Duration(seconds: 1));

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Đã định vị tuyến đường")));
  }

  Future<void> _openRating() async {
    _showLoading();
    await Future.delayed(const Duration(seconds: 1));
    _hideLoading();

    context.pushFigma(const QuickRatingScreen());
  }

  Future<void> _openMetrics() async {
    _showLoading();
    await Future.delayed(const Duration(seconds: 1));
    _hideLoading();

    context.pushFigma(WaterMetricsScreen(stationName: widget.station.name));
  }

  void _showLoading() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  void _hideLoading() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final station = widget.station;
    final stars = station.rating.floor();

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          BluePageHeader(
            title: 'Chi tiết trạm nước',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.pop(context),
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
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                Wrap(
                  spacing: 10,
                  children: [
                    _Tag(text: station.free ? 'Miễn phí' : 'Có phí'),
                    if (station.open247) const _Tag(text: 'Hoạt động 24/7'),
                  ],
                ),

                const SizedBox(height: 16),

                _InfoRow(label: 'Địa chỉ:', value: station.addressLine),

                _InfoRow(
                  label: 'Khoảng cách:',
                  value: '${station.distanceKm} Km từ bạn',
                ),

                _InfoRow(label: 'Chất lượng:', value: station.qualityLabel),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Text("Đánh giá: "),
                    Row(
                      children: [
                        for (int i = 0; i < stars; i++)
                          const Icon(
                            Icons.star,
                            size: 16,
                            color: AppColors.starYellow,
                          ),
                        const SizedBox(width: 6),
                        Text(
                          station.rating.toStringAsFixed(1),
                          style: const TextStyle(color: AppColors.starYellow),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // 🔥 BUTTON CHỈ ĐƯỜNG
                SizedBox(
                  height: 54,
                  child: FilledButton.icon(
                    onPressed: _handleNavigate,
                    icon: const Icon(Icons.navigation_outlined),
                    label: const Text("Chỉ đường"),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _openRating,
                        child: const Text("Đánh giá"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _openMetrics,
                        child: const Text("Kiểm tra"),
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
  final String text;

  const _Tag({required this.text});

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
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black87),
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            TextSpan(
              text: " $value",
              style: const TextStyle(color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
