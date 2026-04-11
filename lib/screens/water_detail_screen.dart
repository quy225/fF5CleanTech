import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/comparea_screen.dart';

import 'check_water_screen.dart';
import 'direction_water_screen.dart';

class WaterDetailScreen extends StatefulWidget {
  const WaterDetailScreen({super.key});

  @override
  State<WaterDetailScreen> createState() => _WaterDetailScreenState();
}

class _WaterDetailScreenState extends State<WaterDetailScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fakeLoad();
  }

  Future<void> _fakeLoad() async {
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => isLoading = false);
  }

  void _showLoading() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  void _hideLoading() {
    Navigator.pop(context);
  }

  // 🔥 automation: chỉ đường
  Future<void> _handleDirection() async {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Đang tìm đường...")));

    await Future.delayed(const Duration(seconds: 1));

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DirectionWaterScreen()),
    );
  }

  // 🔥 automation: đánh giá
  Future<void> _handleRating() async {
    _showLoading();
    await Future.delayed(const Duration(seconds: 1));
    _hideLoading();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CompareaScreen()),
    );
  }

  // 🔥 automation: kiểm tra
  Future<void> _handleCheck() async {
    _showLoading();
    await Future.delayed(const Duration(seconds: 1));
    _hideLoading();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CheckWaterScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Chi tiết trạm nước",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),

            // MAP
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(
                "assets/images/water_map.png",
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),

            // TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Trạm Hải Châu - Sơn Trà",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // TAG
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _tag("Có phí"),
                const SizedBox(width: 70),
                _tag("24/7"),
              ],
            ),

            const SizedBox(height: 12),

            // INFO
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Địa chỉ: K40/05 Trần Văn Dư"),
                  Text("Khoảng cách: 0.3 Km"),
                  Text("Chất lượng: Rất tốt"),
                  Text("Đánh giá: ⭐⭐⭐⭐ (4.0)"),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // BUTTON CHÍNH
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _handleDirection,
                  icon: const Icon(Icons.navigation),
                  label: const Text(
                    "Chỉ đường",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D8CF0),
                    iconColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // 2 BUTTON DƯỚI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _handleRating,
                      child: const Text("Đánh giá"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _handleCheck,
                      child: const Text("Kiểm tra"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }
}
