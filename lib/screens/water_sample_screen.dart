import 'package:flutter/material.dart';

import 'camera_sample_screen.dart';
import 'water_param_screen.dart';

class WaterSampleScreen extends StatefulWidget {
  const WaterSampleScreen({super.key});

  @override
  State<WaterSampleScreen> createState() => _WaterSampleScreenState();
}

class _WaterSampleScreenState extends State<WaterSampleScreen>
    with TickerProviderStateMixin {
  late AnimationController fadeController;
  late AnimationController buttonController;
  late AnimationController imageController;

  late Animation<double> fadeAnim;
  late Animation<double> buttonAnim;
  late Animation<double> imageScale;

  @override
  void initState() {
    super.initState();

    fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    imageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    fadeAnim = CurvedAnimation(parent: fadeController, curve: Curves.easeOut);

    buttonAnim = CurvedAnimation(
      parent: buttonController,
      curve: Curves.elasticOut,
    );

    imageScale = CurvedAnimation(
      parent: imageController,
      curve: Curves.easeOutBack,
    );

    fadeController.forward();

    Future.delayed(const Duration(milliseconds: 400), () {
      imageController.forward();
    });

    Future.delayed(const Duration(milliseconds: 700), () {
      buttonController.forward();
    });
  }

  @override
  void dispose() {
    fadeController.dispose();
    buttonController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFF2D8CF0),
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
                        "NHẬP MẪU NƯỚC",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 68),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // ===== BODY =====
            Expanded(
              child: FadeTransition(
                opacity: fadeAnim,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Thông tin mẫu nước:",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 12),

                        _input(
                          label: "Tên trạm nước:",
                          value: "Trạm cấp nước Sơn Trà",
                        ),

                        _input(
                          label: "Địa chỉ:",
                          value: "Thọ Quang, Sơn Trà, Đà Nẵng",
                        ),

                        _input(
                          label: "Thời gian lấy mẫu:",
                          value: "23/04/2026 09:30",
                          hasIcon: true,
                        ),

                        _input(label: "Người lấy mẫu:", value: "Hồ Văn Quý"),

                        const SizedBox(height: 16),

                        const Text(
                          "Đính kèm ảnh",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 10),

                        // ===== IMAGE BOX (SCALE ANIMATION) =====
                        ScaleTransition(
                          scale: imageScale,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CameraSampleScreen(),
                                ),
                              );
                            },
                            child: Container(
                              height: 220,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade400),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.camera_alt,
                                  size: 40,
                                  color: Color(0xFF2D8CF0),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // ===== BUTTON ANIMATION =====
                        ScaleTransition(
                          scale: buttonAnim,
                          child: Center(
                            child: SizedBox(
                              width: 200,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2D8CF0),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const WaterParamScreen(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "TIẾP THEO",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input({
    required String label,
    required String value,
    bool hasIcon = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 20, end: 0),
        duration: const Duration(milliseconds: 500),
        builder: (context, valueAnim, child) {
          return Transform.translate(
            offset: Offset(0, valueAnim),
            child: child,
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.blue[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(value),
                  if (hasIcon) const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
