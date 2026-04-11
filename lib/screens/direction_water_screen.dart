import 'package:flutter/material.dart';

import 'share_screen.dart';

class DirectionWaterScreen extends StatefulWidget {
  const DirectionWaterScreen({super.key});

  @override
  State<DirectionWaterScreen> createState() => _DirectionWaterScreenState();
}

class _DirectionWaterScreenState extends State<DirectionWaterScreen> {
  bool isNavigating = false;
  double sheetHeight = 320;

  void _toggleNavigation() {
    setState(() {
      isNavigating = !isNavigating;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isNavigating ? "Bắt đầu dẫn đường..." : "Đã dừng dẫn đường",
        ),
      ),
    );
  }

  void _dragUpdate(DragUpdateDetails details) {
    setState(() {
      sheetHeight -= details.delta.dy;
      sheetHeight = sheetHeight.clamp(140, 550);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Đường đi", style: TextStyle(color: Colors.white)),
      ),

      body: Stack(
        children: [
          // 🔥 MAP FULL SCREEN (FIX CHÍNH)
          Positioned.fill(
            child: Image.asset(
              "assets/images/point_map.png",
              fit: BoxFit.cover,
            ),
          ),

          // 🔥 GRADIENT (giống Google Maps)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [Colors.black.withOpacity(0.35), Colors.transparent],
                ),
              ),
            ),
          ),

          // 🔥 GPS FAKE
          if (isNavigating)
            const Center(
              child: Icon(Icons.navigation, color: Colors.blue, size: 40),
            ),

          // 🔥 BOTTOM SHEET (KHÔNG ẢNH HƯỞNG MAP)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              onVerticalDragUpdate: _dragUpdate,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: sheetHeight,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  children: [
                    // HANDLE
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // TITLE
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            "Trạm Hải Châu - Sơn Trà",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ShareScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.share),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: const [
                        Text("⭐ 4.0"),
                        SizedBox(width: 10),
                        Text("5 phút"),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // BUTTONS
                    Row(
                      children: [
                        _btn("Đường đi", Icons.alt_route, () {}),

                        _btn(
                          isNavigating ? "Dừng" : "Bắt đầu",
                          Icons.navigation,
                          _toggleNavigation,
                        ),

                        _btn("Gọi", Icons.phone, () {}),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // IMAGE LIST
                    Expanded(
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [_img(), _img(), _img()],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _btn(String text, IconData icon, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Icon(icon, size: 18),
              const SizedBox(height: 4),
              Text(text, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _img() {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      width: 120,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset("assets/images/place1.png", fit: BoxFit.cover),
      ),
    );
  }
}
