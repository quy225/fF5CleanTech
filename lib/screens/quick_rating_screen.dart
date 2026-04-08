import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import '../widgets/figma_map_image.dart';

/// Luồng đánh giá nhanh — nội dung rút từ các frame “đánh giá nhanh nguồn nước” trong Figma.
class QuickRatingScreen extends StatefulWidget {
  const QuickRatingScreen({super.key});

  @override
  State<QuickRatingScreen> createState() => _QuickRatingScreenState();
}

class _QuickRatingScreenState extends State<QuickRatingScreen> {
  final _page = PageController();
  int _i = 0;

  static const _steps = <({String title, String body})>[
    (
      title: 'Quan sát nhanh',
      body:
          'Phát hiện rác thải và tảo phát triển mạnh. Nước có màu đục — ghi nhận và báo địa phương nếu bất thường.',
    ),
    (
      title: 'Mùi & màu',
      body: 'Nước sạch thường không mùi hôi, không váng dầu. Nếu có mùi clo mạnh hoặc kim loại, cần kiểm tra thêm.',
    ),
    (
      title: 'Gửi đánh giá',
      body: 'Chọn mức độ hài lòng và mô tả ngắn để cộng đồng cập nhật thông tin trạm.',
    ),
  ];

  @override
  void dispose() {
    _page.dispose();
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
            title: 'Đánh giá nhanh',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: List.generate(_steps.length, (i) {
                final active = i <= _i;
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: i < _steps.length - 1 ? 6 : 0),
                    height: 4,
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : AppColors.cardTint,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _page,
              onPageChanged: (v) => setState(() => _i = v),
              itemCount: _steps.length,
              itemBuilder: (context, i) {
                final s = _steps[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      const FigmaMapImage(borderRadius: 16, aspectRatio: 16 / 10),
                      const SizedBox(height: 24),
                      Text(s.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 12),
                      Text(s.body, style: const TextStyle(color: AppColors.textMuted, height: 1.45, fontSize: 15)),
                      if (i == 2) ...[
                        const SizedBox(height: 20),
                        const Text('Mức độ', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Row(
                          children: List.generate(
                            5,
                            (j) => IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.star, color: j < 4 ? AppColors.starYellow : Colors.grey.shade300),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                if (_i > 0)
                  OutlinedButton(
                    onPressed: () {
                      _page.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
                    },
                    child: const Text('Trước'),
                  ),
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                    onPressed: () {
                    if (_i < _steps.length - 1) {
                      _page.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
                    } else {
                      final messenger = ScaffoldMessenger.of(context);
                      Navigator.of(context).pop();
                      messenger.showSnackBar(
                        const SnackBar(content: Text('Đã gửi đánh giá (minh họa)')),
                      );
                    }
                  },
                  child: Text(_i < _steps.length - 1 ? 'Tiếp' : 'Hoàn tất'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
