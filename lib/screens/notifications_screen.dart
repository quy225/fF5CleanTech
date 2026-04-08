import 'package:flutter/material.dart';

import '../navigation/figma_transitions.dart';
import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import 'quick_rating_screen.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        icon: Icons.rate_review_outlined,
        title: 'Đánh giá nguồn nước',
        subtitle: 'Trạm Hải Châu — nhắc bạn gửi đánh giá sau khi sử dụng.',
      ),
      (
        icon: Icons.warning_amber_outlined,
        title: 'Cảnh báo chất lượng',
        subtitle: 'Theo dõi thông số tại khu vực bạn quan tâm.',
      ),
      (
        icon: Icons.comment_outlined,
        title: 'Phản hồi cộng đồng',
        subtitle: 'Có người dùng mới bình luận về trạm gần bạn.',
      ),
      (
        icon: Icons.event_note_outlined,
        title: 'Lịch kiểm định',
        subtitle: 'Trạm dự kiến bảo trì vào cuối tuần.',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Thông báo',
            leading: const SizedBox(width: 48),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final e = items[i];
                return Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.cardTint,
                      child: Icon(e.icon, color: AppColors.primary),
                    ),
                    title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(e.subtitle, style: const TextStyle(fontSize: 13, color: AppColors.textMuted)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: i == 0
                        ? () {
                            context.pushFigma(const QuickRatingScreen());
                          }
                        : null,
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
