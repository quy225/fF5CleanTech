import 'package:flutter/material.dart';

class CommunityCommentScreen extends StatefulWidget {
  const CommunityCommentScreen({super.key});

  @override
  State<CommunityCommentScreen> createState() => _CommunityCommentScreenState();
}

class _CommunityCommentScreenState extends State<CommunityCommentScreen> {
  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> comments = [
    {
      "name": "Nguyễn Văn A",
      "content": "Bài viết rất hay!",
      "likes": 4,
      "liked": false,
    },
    {
      "name": "Trần Thị B",
      "content": "Cần lan tỏa mạnh hơn nữa",
      "likes": 2,
      "liked": false,
    },
  ];

  void _addComment() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      comments.insert(0, {
        "name": "Bạn",
        "content": _controller.text,
        "likes": 0,
        "liked": false,
      });
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            padding: const EdgeInsets.only(top: 40, bottom: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2D8CF0), Color(0xFF5AA9FF)],
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const Expanded(
                  child: Text(
                    "Bình luận",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ===== LIST COMMENT =====
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: comments.length,
              itemBuilder: (_, index) {
                final c = comments[index];

                return _commentItem(c, index);
              },
            ),
          ),

          // ===== INPUT =====
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(blurRadius: 6, color: Colors.black.withOpacity(0.05)),
              ],
            ),
            child: Row(
              children: [
                const CircleAvatar(radius: 18),
                const SizedBox(width: 20),

                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Viết bình luận...",
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                GestureDetector(
                  onTap: _addComment,
                  child: const Icon(Icons.send, color: Colors.blue),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== COMMENT ITEM =====
  Widget _commentItem(Map<String, dynamic> c, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(radius: 18),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // bubble
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4,
                        color: Colors.black.withOpacity(0.05),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c["name"],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(c["content"]),
                    ],
                  ),
                ),

                const SizedBox(height: 6),

                // action
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          c["liked"] = !c["liked"];
                          c["likes"] += c["liked"] ? 1 : -1;
                        });
                      },
                      child: Row(
                        children: [
                          Icon(
                            c["liked"] ? Icons.favorite : Icons.favorite_border,
                            size: 16,
                            color: c["liked"] ? Colors.red : Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text("${c["likes"]}"),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Text("Reply", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
