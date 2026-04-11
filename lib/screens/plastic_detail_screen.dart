import 'dart:async';

import 'package:flutter/material.dart';

import 'collection_point_screen.dart';

class PlasticDetailScreen extends StatefulWidget {
  const PlasticDetailScreen({super.key});

  @override
  State<PlasticDetailScreen> createState() => _PlasticDetailScreenState();
}

class _PlasticDetailScreenState extends State<PlasticDetailScreen> {
  bool loading = true;

  String text1 = "";
  String text2 = "";

  final fullText1 =
      "+ Đáy chai có kí hiệu số 1 hoặc PET\n"
      "+ Trong suốt nhẹ\n"
      "+ Thường dùng cho chai nước ngọt";

  final fullText2 =
      "+ Tháo nhãn và nắp\n"
      "+ Rửa sạch bằng nước\n"
      "+ Làm khô đưa vào tái chế";

  @override
  void initState() {
    super.initState();

    // 🔥 giả lập AI phân tích
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => loading = false);
      _startTyping();
    });
  }

  void _startTyping() async {
    for (int i = 0; i < fullText1.length; i++) {
      await Future.delayed(const Duration(milliseconds: 20));
      setState(() {
        text1 = fullText1.substring(0, i + 1);
      });
    }

    for (int i = 0; i < fullText2.length; i++) {
      await Future.delayed(const Duration(milliseconds: 20));
      setState(() {
        text2 = fullText2.substring(0, i + 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: loading
          ? _loadingScreen()
          : Column(
              children: [
                // ===== HEADER =====
                Container(
                  height: 100,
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
                          "Xử lý rác nhựa",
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
                        // IMAGE
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            "assets/images/chainhua.png",
                            height: 260,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Cách nhận biết:",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 8),

                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 500),
                          opacity: text1.isNotEmpty ? 1 : 0,
                          child: Text(text1),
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
                          child: Text(text2),
                        ),

                        const SizedBox(height: 40),

                        // BUTTON
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CollectionPointScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2D8CF0),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              "Tìm điểm thu gom",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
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

  // ===== LOADING SCREEN =====
  Widget _loadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),

          const SizedBox(height: 20),

          const Text("Đang tìm cách xử lý", style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
