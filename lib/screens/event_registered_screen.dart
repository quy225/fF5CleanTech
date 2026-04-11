import 'package:flutter/material.dart';

import 'event_detail_screen.dart';

class EventRegisteredScreen extends StatefulWidget {
  const EventRegisteredScreen({super.key});

  @override
  State<EventRegisteredScreen> createState() => _EventRegisteredScreenState();
}

class _EventRegisteredScreenState extends State<EventRegisteredScreen> {
  int tabIndex = 0;

  List<String> upcomingEvents = [];
  List<String> pastEvents = ["Nhặt rác bờ biển A"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: Column(
        children: [
          // ===== HEADER =====
          Stack(
            children: [
              Image.asset(
                "assets/images/bannerprofile.png",
                height: 240,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              Container(
                height: 240,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        "Sự kiện đã đăng kí",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              // ===== TAB =====
              Positioned(
                bottom: 12,
                left: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [_tab("Sắp diễn ra", 0), _tab("Đã qua", 1)],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ===== BODY =====
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: tabIndex == 0 ? _buildUpcoming() : _buildPast(),
            ),
          ),
        ],
      ),
    );
  }

  // ===== UPCOMING =====
  Widget _buildUpcoming() {
    if (upcomingEvents.isEmpty) return _emptyState();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: upcomingEvents.length,
      itemBuilder: (_, i) => _eventItem(upcomingEvents[i], isPast: false),
    );
  }

  // ===== PAST =====
  Widget _buildPast() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pastEvents.length,
      itemBuilder: (_, i) => _eventItem(pastEvents[i], isPast: true),
    );
  }

  // ===== EMPTY =====
  Widget _emptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.event_busy, size: 80, color: Colors.grey),
        const SizedBox(height: 10),
        const Text("Chưa có sự kiện nào"),
        const SizedBox(height: 16),

        // 🔥 CTA
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context); // quay lại tìm event
          },
          child: const Text("Khám phá sự kiện"),
        ),
      ],
    );
  }

  // ===== EVENT ITEM =====
  Widget _eventItem(String title, {required bool isPast}) {
    return Dismissible(
      key: Key(title),
      direction: isPast ? DismissDirection.none : DismissDirection.endToStart,

      onDismissed: (_) {
        setState(() {
          upcomingEvents.remove(title);
        });
      },

      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EventDetailScreen(title: title)),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(blurRadius: 8, color: Colors.black.withOpacity(0.05)),
            ],
          ),
          child: Column(
            children: [
              // 👉 IMAGE
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.asset(
                  "assets/images/community.png",
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // 👉 INFO
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.event, color: Colors.blue),
                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),

                    // 🔥 STATUS
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isPast
                            ? Colors.grey.shade300
                            : Colors.green.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        isPast ? "Đã qua" : "Đã đăng kí",
                        style: TextStyle(
                          fontSize: 12,
                          color: isPast ? Colors.grey : Colors.green,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== TAB =====
  Widget _tab(String text, int index) {
    final active = tabIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => tabIndex = index);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? Colors.green : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
