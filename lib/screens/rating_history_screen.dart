import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';

class RatingHistoryScreen extends StatelessWidget {
  const RatingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = [
      (
        place: 'Biển Non Nước',
        text:
            'Nước sạch, không mùi. Vị nhạt, phù hợp tiêu chuẩn. Nhân viên nhiệt tình. Khuyến nghị sử dụng.',
        date: '02/04/2026',
      ),
      (
        place: 'Trạm Hải Châu',
        text: 'Phản ánh tình trạng mất nước kéo dài.',
        date: '28/03/2026',
      ),
      (
        place: 'Khu dân cư An Hải',
        text: 'Mất nước không đúng như thông báo.',
        date: '15/03/2026',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Lịch sử đánh giá',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: entries.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final e = entries[i];
                return Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              e.place,
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                            ),
                            Text(e.date, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(e.text, style: const TextStyle(color: AppColors.textMuted, height: 1.4)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
