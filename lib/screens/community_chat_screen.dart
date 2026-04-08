//DONE
import 'package:flutter/material.dart';

import 'chat_detail_screen.dart';

class CommunityChatScreen extends StatelessWidget {
  const CommunityChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: Column(
        children: [
          const SizedBox(height: 40),

          // 🔥 HEADER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Row(
              children: [
                const CircleAvatar(),

                const SizedBox(width: 20),

                // SEARCH
                Expanded(
                  child: Container(
                    height: 60,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.black26),
                    ),
                    child: const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Tìm kiếm tên",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // 🔥 HOME BUTTON
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context); // 🔥 quay về màn trước
                  },
                  child: const CircleAvatar(
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.home, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // 🔥 LIST USER
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (_, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 6,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChatDetailScreen(),
                        ),
                      );
                    },
                    child: const Row(
                      children: [
                        CircleAvatar(),
                        SizedBox(width: 10),
                        Text(
                          "0812345xxx",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔥 BUTTON +
          Container(
            height: 90,
            width: double.infinity,
            color: Colors.blue,
            child: const Center(
              child: Icon(
                Icons.add,
                size: 30,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
