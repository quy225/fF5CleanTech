import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import '../widgets/figma_map_image.dart';

class QualityOverviewScreen extends StatelessWidget {
  const QualityOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Tổng quan chất lượng nước',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const FigmaMapImage(borderRadius: 16, aspectRatio: 16 / 10),
                const SizedBox(height: 20),
                const Text(
                  'Trạm cấp nước Sơn Trà',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                _RowMetric(label: 'Áp suất nước vào', value: '2,4 bar'),
                _RowMetric(label: 'Áp suất nước ra', value: '2,1 bar'),
                _RowMetric(label: 'Tỷ lệ thất thoát nước', value: '8 %'),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.cardTint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Số liệu minh họa theo màn “Tổng quan” trong Figma — kết nối API thật để cập nhật trực tiếp.',
                    style: TextStyle(color: AppColors.textMuted, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RowMetric extends StatelessWidget {
  const _RowMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(color: AppColors.textMuted)),
        ],
      ),
    );
  }
}
