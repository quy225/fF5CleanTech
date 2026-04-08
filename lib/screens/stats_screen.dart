//DONE
import 'package:flutter/material.dart';

class StatsScreen extends StatelessWidget {
  final double nhua;
  final double kimLoai;
  final double giay;
  final double huuCo;

  const StatsScreen({
    super.key,
    required this.nhua,
    required this.kimLoai,
    required this.giay,
    required this.huuCo,
  });

  double get total => nhua + kimLoai + giay + huuCo;

  // 🔥 lấy giá trị lớn nhất để scale
  double get maxValue {
    return [nhua, kimLoai, giay, huuCo].reduce((a, b) => a > b ? a : b);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Thống kê cá nhân",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== BAR CHART =====
            Container(
              height: 320,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _bar(nhua, Colors.green, "Nhựa"),
                  _bar(kimLoai, Colors.red, "Kim loại"),
                  _bar(giay, Colors.indigo, "Giấy"),
                  _bar(huuCo, Colors.yellow, "Hữu cơ"),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // ===== SUMMARY =====
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Tổng kết:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),

                  Text("Nhựa: ${nhua}kg"),
                  Text("Kim loại: ${kimLoai}kg"),
                  Text("Giấy: ${giay}kg"),
                  Text("Hữu cơ: ${huuCo}kg"),

                  const SizedBox(height: 12),

                  Text(
                    "Tổng : ${total}kg",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== BAR =====
  Widget _bar(double value, Color color, String label) {
    const maxHeight = 180.0;

    final double height = maxValue == 0 ? 0.0 : (value / maxValue) * maxHeight;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // 🔥 số trên đầu cột
        Text("${value}kg", style: const TextStyle(fontSize: 12)),

        const SizedBox(height: 6),

        // 🔥 cột (có animation nhẹ)
        AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          width: 45,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
        ),

        const SizedBox(height: 6),
        Text(label),
      ],
    );
  }
}
