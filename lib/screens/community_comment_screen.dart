//DONE
import 'package:flutter/material.dart';

class CommunityCommentScreen extends StatelessWidget {
  const CommunityCommentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text("Bài viết của 08123xxx"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.search),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 5,
        itemBuilder: (_, index) => const _CommentItem(),
      ),
    );
  }
}

class _CommentItem extends StatelessWidget {
  const _CommentItem();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(),
          const SizedBox(width: 10),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "0812345xxx",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),

                  const Text("Lorem Ipsum is simply dummy"),

                  const SizedBox(height: 8),

                  Row(
                    children: const [
                      Text("4 vote", style: TextStyle(fontSize: 12)),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_upward, size: 16),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_downward, size: 16),
                      Spacer(),
                      Text("reply"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
