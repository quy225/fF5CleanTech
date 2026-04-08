import 'package:flutter/material.dart';

import '../navigation/figma_transitions.dart';
import '../theme/app_theme.dart';
import 'pollution_report_screen.dart';
import 'quality_overview_screen.dart';
import 'quick_rating_screen.dart';
import 'rating_history_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.primary,
            padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 16, 16, 24),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Thêm',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    shadows: [Shadow(offset: Offset(0, 2), blurRadius: 4, color: Color(0x40000000))],
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Tổng quan, báo cáo và lịch sử theo file thiết kế',
                  style: TextStyle(color: Color(0xFFE3F2FD), fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _Tile(
                  icon: Icons.analytics_outlined,
                  title: 'Tổng quan chất lượng nước',
                  onTap: () {
                    context.pushFigma(const QualityOverviewScreen());
                  },
                ),
                _Tile(
                  icon: Icons.report_problem_outlined,
                  title: 'Báo cáo ô nhiễm nguồn nước',
                  onTap: () {
                    context.pushFigma(const PollutionReportScreen());
                  },
                ),
                _Tile(
                  icon: Icons.history,
                  title: 'Lịch sử đánh giá nguồn nước',
                  onTap: () {
                    context.pushFigma(const RatingHistoryScreen());
                  },
                ),
                _Tile(
                  icon: Icons.flash_on_outlined,
                  title: 'Đánh giá nhanh nguồn nước',
                  onTap: () {
                    context.pushFigma(const QuickRatingScreen());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.title, required this.onTap});

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: AppColors.cardTint,
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.primary),
        onTap: onTap,
      ),
    );
  }
}
