import 'package:flutter/material.dart';

import 'review_screen.dart';

class CompareaScreen extends StatefulWidget {
  const CompareaScreen({super.key});

  @override
  State<CompareaScreen> createState() => _CompareaScreenState();
}

class _CompareaScreenState extends State<CompareaScreen> {
  int selectedSubTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ===== HEADER =====
              Container(
                height: 90,
                decoration: const BoxDecoration(
                  color: Color(0xFF2D8CF0),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const Expanded(
                        child: Text(
                          "TỔNG QUAN THÔNG SỐ VÀ VẬN HÀNH",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48), // giữ title ở giữa
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ===== TAB =====
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    _tab("TỔNG QUAN", true),
                    _tab("BÀI ĐÁNH GIÁ", false),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ===== STATS =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _stat("TỔNG SỐ TRẠM", "14", "trạm"),
                    _stat("TRẠM HOẠT ĐỘNG", "12", "trạm"),
                    _stat("CẢNH BÁO", "2", "trạm"),
                    _stat("CHẤT LƯỢNG", "A+", ""),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ===== MAP + CHART =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _card(
                        title: "BẢN ĐỒ TRẠM NƯỚC",
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            "assets/images/water_map.png",
                            height: 110,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _card(
                        title: "HIỆU SUẤT TRẠM",
                        child: SizedBox(
                          height: 110,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _bar(30),
                              _bar(50),
                              _bar(70),
                              _bar(90),
                              _bar(60),
                              _bar(80),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ===== TITLE =====
              const Text(
                "THÔNG SỐ VẬN HÀNH CHI TIẾT",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              // ===== DROPDOWN =====
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Trạm cấp nước Sơn Trà"),
                    Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ===== SUB TAB =====
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    _smallTab("THÔNG SỐ VẬN HÀNH", 0),
                    _smallTab("CHẤT LƯỢNG", 1),
                    _smallTab("BẢO TRÌ", 2),
                    _smallTab("KIỂM TRA", 3),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ===== INFO BOX =====
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade100),
                ),
                child: _buildContent(),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ===== WIDGETS =====

  Widget _tab(String text, bool active) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (text == "BÀI ĐÁNH GIÁ") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ReviewScreen()),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? Colors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : Colors.black,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _smallTab(String text, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedSubTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selectedSubTab == index ? Colors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 10,
              color: selectedSubTab == index ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _stat(String title, String value, String sub) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 10)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(sub, style: const TextStyle(fontSize: 10)),
      ],
    );
  }

  Widget _card({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 6),
        ],
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (selectedSubTab == 0) {
      return Row(
        children: [
          Expanded(
            child: Column(
              children: [
                _info("Áp suất nước vào", "5.2 bar"),
                _info("Áp suất nước ra", "4.8 bar"),
                _info("Công suất xử lý", "5.000 m³/ngày"),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                _info("Tỷ lệ thất thoát", "15%"),
                _info("Điện năng tiêu thụ", "0.55 kWh/m³"),
                _info("Chi phí vận hành", "2400 VNĐ/m³"),
              ],
            ),
          ),
        ],
      );
    }

    if (selectedSubTab == 1) {
      return Row(
        children: [
          Expanded(
            child: Column(
              children: [
                _info("Độ pH", "7.2"),
                _info("Clo dư", "0.4 mg/l"),
                _info("Độ đục", "0.8"),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                _info("Coliform", "0"),
                _info("E.coli", "0"),
                _info("TDS", "185"),
              ],
            ),
          ),
        ],
      );
    }

    if (selectedSubTab == 2) {
      return const Center(child: Text("Dữ liệu bảo trì"));
    }

    return const Center(child: Text("Dữ liệu kiểm tra"));
  }

  Widget _bar(double height) {
    return Container(
      width: 10,
      height: height,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _info(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 10)),
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.symmetric(vertical: 6),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(6),
            ),
            alignment: Alignment.center,
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
