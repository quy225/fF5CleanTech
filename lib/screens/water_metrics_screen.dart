import 'package:flutter/material.dart';

import '../navigation/figma_transitions.dart';
import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import 'sample_check_screen.dart';

/// Màn hình nhập / xem chỉ số tham khảo (minh họa theo luồng kiểm tra nguồn nước).
class WaterMetricsScreen extends StatefulWidget {
  const WaterMetricsScreen({super.key, required this.stationName});

  final String stationName;

  @override
  State<WaterMetricsScreen> createState() => _WaterMetricsScreenState();
}

class _WaterMetricsScreenState extends State<WaterMetricsScreen> {
  double _ph = 7.2;
  double _turbidity = 2;
  double _tds = 180;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Kiểm tra chỉ số',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  widget.stationName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Giá trị minh họa — đo thực tế cần thiết bị hoặc phòng lab.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                ),
                const SizedBox(height: 20),
                _MetricCard(
                  title: 'pH',
                  value: _ph.toStringAsFixed(1),
                  child: Slider(
                    value: _ph,
                    min: 4,
                    max: 10,
                    divisions: 60,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _ph = v),
                  ),
                ),
                _MetricCard(
                  title: 'Độ đục (NTU)',
                  value: _turbidity.toStringAsFixed(1),
                  child: Slider(
                    value: _turbidity,
                    min: 0,
                    max: 20,
                    divisions: 40,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _turbidity = v),
                  ),
                ),
                _MetricCard(
                  title: 'TDS (ppm)',
                  value: _tds.round().toString(),
                  child: Slider(
                    value: _tds,
                    min: 0,
                    max: 1200,
                    divisions: 48,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _tds = v),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(52),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    context.pushFigma(const SampleCheckScreen());
                  },
                  child: const Text('Tiếp tục: kiểm tra mẫu nước'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.title, required this.value, required this.child});

  final String title;
  final String value;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardTint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(value, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
            ],
          ),
          child,
        ],
      ),
    );
  }
}
