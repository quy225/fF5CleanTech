//DONE
import 'package:flutter/material.dart';

class ChatDetailScreen extends StatelessWidget {
  const ChatDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          // 🔥 HEADER
          Container(
            padding: const EdgeInsets.only(
              top: 60,
              left: 10,
              right: 10,
              bottom: 10,
            ),
            color: Colors.blue,
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                ),
                const Expanded(
                  child: Text(
                    "0812345xxx",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      fontSize: 22,
                    ),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 🔥 CHAT LIST
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: const [
                _MessageBubble(isMe: true),
                _MessageBubble(isMe: false),
                _MessageBubble(isMe: true),
                _MessageBubble(isMe: false),
                _MessageBubble(isMe: true),
              ],
            ),
          ),

          // 🔥 INPUT
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey.shade200,
                    ),
                    child: const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Nhập tin nhắn..."),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.send, color: Colors.blue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🔥 BUBBLE
class _MessageBubble extends StatelessWidget {
  final bool isMe;

  const _MessageBubble({required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isMe) const CircleAvatar(),

        if (!isMe) const SizedBox(width: 6),

        Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isMe ? Colors.blue : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "Lorem Ipsum is simply dummy",
            style: TextStyle(color: Colors.black),
          ),
        ),

        if (isMe) const SizedBox(width: 6),

        if (isMe) const CircleAvatar(),
      ],
    );
  }
}
