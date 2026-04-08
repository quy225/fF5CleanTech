import 'package:flutter/material.dart';

class SearchHistoryScreen extends StatelessWidget {
  const SearchHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              height: 90,
              decoration: const BoxDecoration(
                color: Color(0xFF2D8CF0),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: const Center(
                child: Text(
                  "Lịch sử tìm kiếm",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // SEARCH BAR
            _searchBar(context),

            const SizedBox(height: 20),

            // LIST
            const _item("Trạm Hải Châu - Sơn Trà"),
            const _item("Trạm Hải Châu - Sơn Trà"),
            const _item("Trạm Hải Châu - Sơn Trà"),
          ],
        ),
      ),
    );
  }

  Widget _searchBar(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          const Icon(Icons.search),
          const SizedBox(width: 10),
          const Expanded(child: Text("Tìm kiếm trạm nước...")),

          // CAMERA
          GestureDetector(
            // onTap: () {
            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(builder: (_) => const SearchByImageScreen()),
            //   );
            // },
            // child: const Icon(Icons.camera_alt),
          ),

          const SizedBox(width: 10),

          // MIC
          GestureDetector(
            // onTap: () {
            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(builder: (_) => const VoiceSearchScreen()),
            //   );
            // },
            child: const Icon(Icons.mic),
          ),
        ],
      ),
    );
  }
}

class _item extends StatelessWidget {
  final String text;
  const _item(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey)),
      ),
      child: Row(
        children: [
          const Icon(Icons.history),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }
}
