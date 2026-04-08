//DONE
import 'package:flutter/material.dart';

import 'event_detail_screen.dart';

class EventRegisteredScreen extends StatefulWidget {
  const EventRegisteredScreen({super.key});

  @override
  State<EventRegisteredScreen> createState() => _EventRegisteredScreenState();
}

class _EventRegisteredScreenState extends State<EventRegisteredScreen> {
  int tabIndex = 0;

  // 👉 DATA GIẢ
  final List<String> pastEvents = ["Nhặt rác bờ biển A"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          // 🔥 HEADER + BANNER
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                child: Image.asset(
                  "assets/images/bannerprofile.png",
                  height: 260,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Sự kiện đã đăng kí",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),
                    ],
                  ),
                ),
              ),

              // 🔥 TAB
              Positioned(
                bottom: 10,
                left: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [_tab("Sắp diễn ra", 0), _tab("Đã qua", 1)],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 🔥 BODY THEO TAB
          Expanded(child: tabIndex == 0 ? _emptyState() : _pastEventList()),
        ],
      ),
    );
  }

  // 🔥 EMPTY
  Widget _emptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.brown.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Opacity(
              opacity: 0.6,
              child: Image.asset("assets/images/box.png", width: 120),
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Text(
          "Bạn chưa đăng kí sự kiện nào",
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ],
    );
  }

  // 🔥 LIST ĐÃ QUA
  Widget _pastEventList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pastEvents.length,
      itemBuilder: (_, index) {
        return _eventItem(pastEvents[index]);
      },
    );
  }

  // 🔥 ITEM EVENT
  Widget _eventItem(String title) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EventDetailScreen(title: title)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black12),
        ),
        child: Row(
          children: [
            const Icon(Icons.beach_access, color: Colors.blue),
            const SizedBox(width: 10),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),

            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
          ],
        ),
      ),
    );
  }

  // 🔥 TAB BUTTON
  Widget _tab(String text, int index) {
    final isActive = tabIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            tabIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? Colors.green : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
