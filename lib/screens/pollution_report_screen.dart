import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';

class PollutionReportScreen extends StatefulWidget {
  const PollutionReportScreen({super.key});

  @override
  State<PollutionReportScreen> createState() => _PollutionReportScreenState();
}

class _PollutionReportScreenState extends State<PollutionReportScreen> {
  final _where = TextEditingController();
  final _detail = TextEditingController();

  @override
  void dispose() {
    _where.dispose();
    _detail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Báo cáo ô nhiễm',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'Mô tả vị trí và hiện tượng quan sát được. Thông tin sẽ được gửi dạng minh họa.',
                  style: TextStyle(color: AppColors.textMuted),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _where,
                  decoration: const InputDecoration(
                    labelText: 'Vị trí / tọa độ gần đúng',
                    filled: true,
                    fillColor: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _detail,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    labelText: 'Chi tiết (màu nước, mùi, xả thải…)',
                    alignLabelWithHint: true,
                    filled: true,
                    fillColor: Color(0xFFF5F5F5),
                  ),
                ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add_a_photo_outlined),
                  label: const Text('Đính kèm ảnh (minh họa)'),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(52),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đã ghi nhận báo cáo (minh họa)')),
                    );
                  },
                  child: const Text('Gửi báo cáo'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
