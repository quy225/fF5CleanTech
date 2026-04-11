import 'package:flutter/material.dart';

import 'community_chat_screen.dart';
import 'community_comment_screen.dart';
import 'create_post_screen.dart';
import 'my_posts_screen.dart';

class EventCommunityScreen extends StatefulWidget {
  const EventCommunityScreen({super.key});

  @override
  State<EventCommunityScreen> createState() => _EventCommunityScreenState();
}

class _EventCommunityScreenState extends State<EventCommunityScreen> {
  int selectedFilter = 0;
  bool isLiked = false;
  int likeCount = 10;

  final filters = ["Tất cả", "Biển", "Lọc nước"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
                ),
              ),
              child: Row(
                children: [
                  // 🔥 BACK BUTTON
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context); // quay về màn trước
                    },
                  ),

                  // 👉 avatar
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MyPostsScreen(),
                        ),
                      );
                    },
                    child: const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: Colors.blue),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // 👉 input post
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CreatePostScreen(),
                          ),
                        );
                      },
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          "Bạn đang nghĩ gì?",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // 👉 chat
                  IconButton(
                    icon: const Icon(Icons.chat, color: Colors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CommunityChatScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ===== FILTER =====
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filters.length,
                itemBuilder: (_, index) {
                  final active = selectedFilter == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilter = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: active ? Colors.blue : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        filters[index],
                        style: TextStyle(
                          color: active ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // ===== LIST =====
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [_postCard(context)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _postCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.05)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== USER =====
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const CircleAvatar(),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "0812345xxx",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Đà Nẵng",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () => _showShareSheet(context),
                ),
              ],
            ),
          ),

          // ===== CONTENT =====
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Hãy Cùng Bảo Vệ Đại Dương 🌊",
              style: TextStyle(fontSize: 16),
            ),
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/community.png',
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 10),

          // ===== STATS =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("$likeCount lượt thích"),
                const Text("10 bình luận"),
              ],
            ),
          ),

          const Divider(),

          // ===== ACTION =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _actionBtn(
                icon: isLiked ? Icons.favorite : Icons.favorite_border,
                text: "Thích",
                color: isLiked ? Colors.red : Colors.black,
                onTap: () {
                  setState(() {
                    isLiked = !isLiked;
                    likeCount += isLiked ? 1 : -1;
                  });
                },
              ),
              _actionBtn(
                icon: Icons.comment,
                text: "Bình luận",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CommunityCommentScreen(),
                    ),
                  );
                },
              ),
              _actionBtn(
                icon: Icons.share,
                text: "Chia sẻ",
                onTap: () => _showShareSheet(context),
              ),
            ],
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _actionBtn({
    required IconData icon,
    required String text,
    Color color = Colors.black,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 6),
            Text(text),
          ],
        ),
      ),
    );
  }
}

// ===== SHARE SHEET =====
void _showShareSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    builder: (_) => Container(
      padding: const EdgeInsets.all(16),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(leading: Icon(Icons.person), title: Text("Trang cá nhân")),
          ListTile(leading: Icon(Icons.group), title: Text("Cộng đồng")),
          ListTile(leading: Icon(Icons.link), title: Text("Copy link")),
        ],
      ),
    ),
  );
}
