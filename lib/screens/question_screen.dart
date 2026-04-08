// import 'package:flutter/material.dart';

// import '../theme/app_theme.dart';
// import '../widgets/blue_page_header.dart';

// class QuestionItem {
//   const QuestionItem({required this.q, required this.a});

//   final String q;
//   final String a;
// }

// class QuestionScreen extends StatelessWidget {
//   const QuestionScreen({super.key});

//   static const _items = <QuestionItem>[
//     QuestionItem(
//       q: 'Làm sao biết nước tại trạm có an toàn?',
//       a: 'Quan sát màu, mùi, váng; đọc thông tin trạm trên app và ưu tiên nước đã xử lý hoặc kiểm định định kỳ.',
//     ),
//     QuestionItem(
//       q: 'Trạm miễn phí và có phí khác nhau thế nào?',
//       a: 'Trạm miễn phí do địa phương hoặc nhà tài trợ vận hành; trạm có phí thường có máy lọc bảo trì riêng — cả hai đều cần kiểm tra chất lượng.',
//     ),
//     QuestionItem(
//       q: 'Tôi có thể báo ô nhiễm nước ở đâu trong app?',
//       a: 'Vào mục Hồ sơ → Thêm — tổng quan & báo cáo → Báo cáo ô nhiễm nguồn nước.',
//     ),
//     QuestionItem(
//       q: 'Kết quả “kiểm tra mẫu nước” có phải xét nghiệm thật không?',
//       a: 'Đó là minh họa tham khảo. Kết luận y tế cần phòng lab được cấp phép.',
//     ),
//     QuestionItem(
//       q: 'Làm sao tham gia sự kiện cộng đồng?',
//       a: 'Xem tab Sự kiện — thông tin đăng ký là dữ liệu demo trong app.',
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FA),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           BluePageHeader(
//             title: 'Hỏi đáp',
//             leading: const SizedBox(width: 48),
//           ),
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: _items.length,
//               itemBuilder: (context, i) {
//                 final e = _items[i];
//                 return Card(
//                   margin: const EdgeInsets.only(bottom: 10),
//                   color: Colors.white,
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     side: BorderSide(color: AppColors.cardTint, width: 2),
//                   ),
//                   child: ExpansionTile(
//                     initiallyExpanded: i == 0,
//                     tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//                     title: Text(e.q, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
//                     iconColor: AppColors.primary,
//                     collapsedIconColor: AppColors.primary,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                         child: Align(
//                           alignment: Alignment.centerLeft,
//                           child: Text(e.a, style: const TextStyle(color: AppColors.textMuted, height: 1.45)),
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//DONE
import 'package:flutter/material.dart';

import 'main_shell.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  String? selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔥 BACKGROUND
          SizedBox.expand(
            child: Image.asset(
              "assets/images/bg_question.png", // 👉 ảnh của bạn
              fit: BoxFit.cover,
            ),
          ),

          // 🔥 CONTENT
          Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 500),

                const Text(
                  "Bạn đang sống ở đâu?",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Câu trả lời này sẽ giúp chúng tôi cung cấp cho bạn các thông tin phù hợp nhất.",
                  style: TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 30),

                _option("Khu vực thành thị"),
                const SizedBox(height: 16),
                _option("Khu vực nông thôn"),

                const Spacer(),

                // 🔥 BUTTON
                GestureDetector(
                  onTap: () {
                    if (selected == "Khu vực nông thôn") {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MainShell(
                            username: "0812345xxx",
                            onLogout: () {},
                          ),
                        ),
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.brown,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "Trải nghiệm ngay",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 OPTION
  Widget _option(String text) {
    final isSelected = selected == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selected = text;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const CircleAvatar(),
            const SizedBox(width: 12),

            Expanded(child: Text(text)),

            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green),
                color: isSelected ? Colors.green : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
