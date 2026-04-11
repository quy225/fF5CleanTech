import 'dart:async';

import 'package:flutter/material.dart';

import 'collection_point_screen.dart';

class MetalDetailScreen extends StatefulWidget {
  const MetalDetailScreen({super.key});

  @override
  State<MetalDetailScreen> createState() => _MetalDetailScreenState();
}

class _MetalDetailScreenState extends State<MetalDetailScreen> {
  bool loading = true;

  String text1 = "";
  String text2 = "";

  final fullText1 =
      "+ Bề mặt sáng, ánh kim\n"
      "+ Có thể bị hút bởi nam châm (sắt, thép)\n"
      "+ Nặng hơn nhựa\n"
      "+ Thường là lon nước, hộp kim loại";

  final fullText2 =
      "+ Rửa sạch dầu mỡ, thức ăn\n"
      "+ Phân loại (nhôm, sắt)\n"
      "+ Nén gọn để tiết kiệm diện tích\n"
      "+ Đưa đến điểm thu gom kim loại";

  @override
  void initState() {
    super.initState();

    // giả lập AI
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => loading = false);
      _startTyping();
    });
  }

  void _startTyping() async {
    for (int i = 0; i < fullText1.length; i++) {
      await Future.delayed(const Duration(milliseconds: 15));
      setState(() {
        text1 = fullText1.substring(0, i + 1);
      });
    }

    for (int i = 0; i < fullText2.length; i++) {
      await Future.delayed(const Duration(milliseconds: 15));
      setState(() {
        text2 = fullText2.substring(0, i + 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2F5),

      body: loading
          ? _loadingScreen()
          : Column(
              children: [
                // ===== HEADER (METAL STYLE) =====
                Container(
                  height: 110,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
                    ),
                  ),
                  child: SafeArea(
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                        const Text(
                          "Xử lý rác kim loại",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ===== IMAGE =====
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Stack(
                            children: [
                              Image.asset(
                                "assets/images/kimloai.png",
                                height: 260,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),

                              // overlay nhẹ cho đẹp
                              Container(
                                height: 260,
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.2),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ===== TITLE =====
                        const Text(
                          "Cách nhận biết",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 8),

                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 500),
                          opacity: text1.isNotEmpty ? 1 : 0,
                          child: Text(
                            text1,
                            style: const TextStyle(height: 1.5),
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Cách xử lý",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 8),

                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 500),
                          opacity: text2.isNotEmpty ? 1 : 0,
                          child: Text(
                            text2,
                            style: const TextStyle(height: 1.5),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // ===== BUTTON =====
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CollectionPointScreen(),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.location_on,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "Tìm điểm thu gom",
                              style: TextStyle(color: Colors.white),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2D8CF0),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  // ===== LOADING =====
  Widget _loadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),

          const SizedBox(height: 20),

          const Text(
            "Đang phân tích kim loại...",
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
