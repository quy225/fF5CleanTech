import 'package:flutter/material.dart';

class NotificationDetailScreen extends StatefulWidget {
  const NotificationDetailScreen({super.key});

  @override
  State<NotificationDetailScreen> createState() =>
      _NotificationDetailScreenState();
}

class _NotificationDetailScreenState extends State<NotificationDetailScreen> {
  bool isRead = false;

  @override
  void initState() {
    super.initState();

    // 🔥 automation: auto mark as read
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        isRead = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: Column(
        children: [
          // ===== HEADER =====
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                child: Image.asset(
                  "assets/images/bannerprofile.png",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // 👉 overlay
              Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(30),
                  ),
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),

                      const Expanded(
                        child: Text(
                          "Chi tiết thông báo",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.white),
                        onPressed: () {
                          // TODO: share notification
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ===== CONTENT =====
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // 🔥 CARD
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black.withOpacity(0.05),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 👉 TITLE + STATUS
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                "Thông báo sự kiện môi trường",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            if (!isRead)
                              const Icon(
                                Icons.circle,
                                size: 10,
                                color: Colors.blue,
                              ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          "Hôm nay • 10:30 AM",
                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          "Figma ipsum stroke overflow link scale italic effect pixel pixel bold slice ipsum frame union frame prototype font invite...",
                          style: TextStyle(height: 1.6),
                        ),

                        const SizedBox(height: 16),

                        // 👉 IMAGE
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            "assets/images/homebanner.png",
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          "bullet comment figma shadow resizing create underline vector shadow italic.\n\nFigma ipsum stroke overflow link scale italic effect pixel pixel bold slice ipsum frame union frame prototype...",
                          style: TextStyle(height: 1.6),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ===== ACTION BUTTON =====
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              isRead = !isRead;
                            });
                          },
                          icon: Icon(
                            isRead
                                ? Icons.mark_email_read
                                : Icons.mark_email_unread,
                          ),
                          label: Text(isRead ? "Đã đọc" : "Đánh dấu đã đọc"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: action
                          },
                          icon: const Icon(Icons.open_in_new),
                          label: const Text("Mở thêm"),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
