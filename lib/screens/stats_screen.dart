import 'dart:async';

import 'package:flutter/material.dart';

class StatsScreen extends StatefulWidget {
  final double? nhua;
  final double? kimLoai;
  final double? giay;
  final double? huuCo;

  const StatsScreen({
    super.key,
    this.nhua,
    this.kimLoai,
    this.giay,
    this.huuCo,
  });

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  double a = 0, b = 0, c = 0, d = 0;

  late double nhua;
  late double kimLoai;
  late double giay;
  late double huuCo;

  @override
  void initState() {
    super.initState();

    // ✅ nếu có truyền → dùng thật
    // ❌ không truyền → dùng demo
    nhua = widget.nhua ?? 2.5;
    kimLoai = widget.kimLoai ?? 1.2;
    giay = widget.giay ?? 3.0;
    huuCo = widget.huuCo ?? 1.8;

    _startAnimation();
  }

  Future<void> _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() => a = nhua);

    await Future.delayed(const Duration(milliseconds: 150));
    setState(() => b = kimLoai);

    await Future.delayed(const Duration(milliseconds: 150));
    setState(() => c = giay);

    await Future.delayed(const Duration(milliseconds: 150));
    setState(() => d = huuCo);
  }

  double get total => nhua + kimLoai + giay + huuCo;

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
          icon: const Icon(Icons.arrow_back, color: Colors.white),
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
                  _bar(a, Colors.green, "Nhựa"),
                  _bar(b, Colors.red, "Kim loại"),
                  _bar(c, Colors.indigo, "Giấy"),
                  _bar(d, Colors.orange, "Hữu cơ"),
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
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value),
          duration: const Duration(milliseconds: 600),
          builder: (context, val, child) {
            return Text(
              "${val.toStringAsFixed(1)}kg",
              style: const TextStyle(fontSize: 12),
            );
          },
        ),

        const SizedBox(height: 6),

        AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutCubic,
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
