import 'package:flutter/material.dart';
import 'water_result_screen.dart';

class WaterSourceReviewScreen extends StatefulWidget {
  const WaterSourceReviewScreen({super.key});

  @override
  State<WaterSourceReviewScreen> createState() =>
      _WaterSourceReviewScreenState();
}

class _WaterSourceReviewScreenState extends State<WaterSourceReviewScreen> {
  Offset marker = const Offset(200, 120);
  double scale = 1;

  final tempCtrl = TextEditingController(text: "26");
  final phCtrl = TextEditingController(text: "7.2");
  final turbidityCtrl = TextEditingController(text: "35");

  bool get canSubmit =>
      tempCtrl.text.isNotEmpty &&
      phCtrl.text.isNotEmpty &&
      turbidityCtrl.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),

      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              height: 80,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "ĐÁNH GIÁ NGUỒN NƯỚC",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // ===== MAP CARD =====
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F0FA),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "BẢN ĐỒ NGUỒN NƯỚC",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),

                          SizedBox(
                            height: 280, // 🔥 to hơn
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: GestureDetector(
                                onTapDown: (details) {
                                  setState(() {
                                    marker = details.localPosition;
                                  });
                                },
                                onDoubleTap: () {
                                  setState(() {
                                    scale = scale == 1 ? 2 : 1;
                                  });
                                },
                                child: InteractiveViewer(
                                  minScale: 1,
                                  maxScale: 5,
                                  child: AnimatedScale(
                                    scale: scale,
                                    duration: const Duration(milliseconds: 300),
                                    child: Stack(
                                      children: [
                                        Image.asset(
                                          "assets/images/map.png",
                                          width: MediaQuery.of(
                                            context,
                                          ).size.width,
                                          fit: BoxFit.cover,
                                        ),

                                        // 📍 MARKER
                                        AnimatedPositioned(
                                          duration: const Duration(
                                            milliseconds: 300,
                                          ),
                                          left: marker.dx - 15,
                                          top: marker.dy - 30,
                                          child: const Icon(
                                            Icons.location_on,
                                            color: Colors.red,
                                            size: 32,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ===== ACTION BOX =====
                    Row(
                      children: [
                        Expanded(
                          child: _box(
                            "CHỤP ẢNH NGUỒN NƯỚC",
                            const Icon(
                              Icons.camera_alt,
                              color: Colors.blue,
                              size: 28,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _box(
                            "PHÂN TÍCH TỰ ĐỘNG",
                            ElevatedButton(
                              onPressed: () {
                                // 🔥 automation
                                setState(() {
                                  tempCtrl.text = "28";
                                  phCtrl.text = "6.5";
                                  turbidityCtrl.text = "45";
                                });
                              },
                              child: const Text("Phát hiện"),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // ===== INPUT =====
                    _input(
                      "Địa điểm",
                      TextEditingController(text: "Sông Hồng – Đoạn Hà Nội"),
                    ),

                    Row(
                      children: [
                        Expanded(child: _input("Nhiệt độ", tempCtrl)),
                        const SizedBox(width: 8),
                        Expanded(child: _input("pH", phCtrl)),
                        const SizedBox(width: 8),
                        Expanded(child: _input("Độ đục", turbidityCtrl)),
                      ],
                    ),

                    const SizedBox(height: 10),

                    _input(
                      "Ghi chú",
                      TextEditingController(
                        text: "Phát hiện rác thải và nước đục",
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ===== BUTTON =====
                    SizedBox(
                      width: 200,
                      child: ElevatedButton(
                        onPressed: canSubmit
                            ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const WaterResultScreen(),
                                  ),
                                );
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2D8CF0),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          "GỬI",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== BOX =====
  Widget _box(String title, Widget child) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(blurRadius: 6, color: Colors.black.withOpacity(0.05)),
        ],
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 11)),
          const SizedBox(height: 10),
          Expanded(child: Center(child: child)),
        ],
      ),
    );
  }

  // ===== INPUT =====
  Widget _input(String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: ctrl,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
