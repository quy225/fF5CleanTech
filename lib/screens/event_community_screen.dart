//DONE

import 'package:flutter/material.dart';

import 'community_chat_screen.dart';
import 'community_comment_screen.dart';
import 'create_post_screen.dart';
import 'my_posts_screen.dart';

class EventCommunityScreen extends StatelessWidget {
  const EventCommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(32),
          children: [
            // HEADER
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MyPostsScreen()),
                    );
                  },
                  child: const CircleAvatar(),
                ),
                const SizedBox(width: 8),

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
                      height: 45,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black26),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Đăng bài viết cộng đồng ...",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                          Icon(Icons.image_outlined),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CommunityChatScreen(),
                      ),
                    );
                  },
                  child: const CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 187, 187, 187),
                    child: Icon(Icons.chat_bubble_outline, color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 52),

            // FILTER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _FilterBtn("Tất cả", true),
                _FilterBtn("Biển", false),
                _FilterBtn("Lọc nước", false),
              ],
            ),

            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),

            // POST
            _postCard(context),
          ],
        ),
      ),
    );
  }

  // FIX: truyền context vào
  Widget _postCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(),
              const SizedBox(width: 8),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "0812345xxx",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Quận Hải Châu, Đà Nẵng",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  _showShareSheet(context);
                },
                child: const Icon(Icons.more_vert),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("Biển", style: TextStyle(color: Colors.white)),
          ),

          const SizedBox(height: 10),

          const Text(
            "Hãy Cùng Bảo Vệ Đại Dương - Nói Không Với Rác Thải Biển!",
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/community.png',
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("10 vote"), Text("10 comment")],
          ),

          const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.arrow_back_ios, size: 18),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, size: 18),
                ],
              ),

              // 👉 chat (có thể dùng sau)
              const Icon(Icons.chat_bubble_outline),

              // 👉 SHARE → chuyển màn
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CommunityCommentScreen(),
                    ),
                  );
                },
                child: const Icon(Icons.share),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// FILTER BUTTON
class _FilterBtn extends StatelessWidget {
  final String text;
  final bool active;

  const _FilterBtn(this.text, this.active);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Colors.blue : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: active ? Colors.white : Colors.black),
      ),
    );
  }
}

// FIX: thêm widget _item
Widget _item(IconData icon, String text) {
  return ListTile(leading: Icon(icon), title: Text(text), onTap: () {});
}

// SHARE SHEET
void _showShareSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _item(Icons.person, "Chia sẻ lên trang cá nhân"),
            _item(Icons.group_add, "Chia sẻ lên cộng đồng"),
            _item(Icons.chat, "Gửi qua chat"),
            _item(Icons.link, "Sao chép liên kết"),
            _item(Icons.more_horiz, "Khác"),
          ],
        ),
      );
    },
  );
}
