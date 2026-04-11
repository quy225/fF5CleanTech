import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/review_screen.dart';

class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({super.key});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen>
    with TickerProviderStateMixin {
  late AnimationController fadeController;
  late AnimationController buttonController;

  late Animation<double> fadeAnim;
  late Animation<double> buttonAnim;

  @override
  void initState() {
    super.initState();

    fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    fadeAnim = CurvedAnimation(parent: fadeController, curve: Curves.easeOut);

    buttonAnim = CurvedAnimation(
      parent: buttonController,
      curve: Curves.elasticOut,
    );

    fadeController.forward();

    Future.delayed(const Duration(milliseconds: 500), () {
      buttonController.forward();
    });
  }

  @override
  void dispose() {
    fadeController.dispose();
    buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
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
                        "VIẾT ĐÁNH GIÁ",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 12),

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
                          "Đánh giá trạm nước",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 12),

                        _rating("Chất lượng nước", 4, delay: 0),
                        _rating("Dịch vụ", 5, delay: 150),
                        _rating("Vệ sinh", 3, delay: 300),

                        const SizedBox(height: 12),

                        const Text("Nhận xét của bạn"),
                        const SizedBox(height: 6),

                        _fadeUp(
                          delay: 400,
                          child: Container(
                            height: 100,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.blue[100],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              "Nước sạch, không mùi. Vị nhạt, phù hợp tiêu chuẩn.\n"
                              "Nhân viên phục vụ nhiệt tình. Khu vực trạm sạch sẽ.\n"
                              "Khuyến nghị sử dụng",
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        const Text("Thêm ảnh"),
                        const SizedBox(height: 8),

                        Row(
                          children: [
                            _imageItem("assets/images/img1.png", 500),
                            const SizedBox(width: 8),
                            _imageItem("assets/images/img2.png", 600),
                            const SizedBox(width: 8),
                            _addImageBox(700),
                          ],
                        ),

                        const SizedBox(height: 30),

                        // BUTTON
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
                                      builder: (_) => const ReviewScreen(),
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

  // ⭐ STAR ANIMATION
  Widget _rating(String title, int star, {int delay = 0}) {
    return _fadeUp(
      delay: delay,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 6),
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: star),
            duration: const Duration(milliseconds: 600),
            builder: (context, value, _) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < value ? Icons.star : Icons.star_border,
                      color: Colors.yellow,
                    );
                  }),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // 🧾 FADE UP
  Widget _fadeUp({required Widget child, int delay = 0}) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 20, end: 0),
      duration: Duration(milliseconds: 500 + delay),
      builder: (context, value, child) {
        return Transform.translate(offset: Offset(0, value), child: child);
      },
      child: child,
    );
  }

  // 🖼 IMAGE SCALE
  Widget _imageItem(String path, int delay) {
    return Expanded(
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0.8, end: 1),
        duration: Duration(milliseconds: 400 + delay),
        builder: (context, value, child) {
          return Transform.scale(scale: value, child: child);
        },
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }

  Widget _addImageBox(int delay) {
    return Expanded(
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0.8, end: 1),
        duration: Duration(milliseconds: 400 + delay),
        builder: (context, value, child) {
          return Transform.scale(scale: value, child: child);
        },
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade400),
          ),
          child: const Icon(Icons.camera_alt, color: Color(0xFF2D8CF0)),
        ),
      ),
    );
  }
}
