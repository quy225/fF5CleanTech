//DONE

import 'package:flutter/material.dart';

import 'stats_screen.dart';

class AddTrashScreen extends StatefulWidget {
  const AddTrashScreen({super.key});

  @override
  State<AddTrashScreen> createState() => _AddTrashScreenState();
}

class _AddTrashScreenState extends State<AddTrashScreen> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  String selectedType = "Nhựa -PET";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Thêm rác đã phân loại",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== LOẠI RÁC =====
            _buildLabel("Loại rác"),
            _buildBox(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedType,
                  isExpanded: true,
                  items: ["Nhựa -PET", "Kim loại", "Giấy", "Hữu cơ"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() => selectedType = value!);
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ===== SỐ LƯỢNG =====
            _buildLabel("Số lượng"),
            Row(
              children: [
                Expanded(
                  child: _buildBox(
                    child: TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintText: "1.5",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 60,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text("kg"),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ===== ĐỊA ĐIỂM =====
            _buildLabel("Địa điểm"),
            _buildBox(child: const Text("Trạm thu gom Nguyễn Văn Linh")),

            const SizedBox(height: 16),

            // ===== GHI CHÚ =====
            _buildLabel("Ghi chú"),
            _buildBox(
              height: 100,
              child: TextField(
                controller: noteController,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: "Chai nước đã được rửa sạch",
                  border: InputBorder.none,
                ),
              ),
            ),

            const Spacer(),

            // ===== BUTTON =====
            SizedBox(
              width: double.infinity,
              height: 70,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2D8CF0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  double amount = double.tryParse(amountController.text) ?? 0;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StatsScreen(
                        nhua: selectedType.contains("Nhựa") ? amount : 0,
                        kimLoai: selectedType == "Kim loại" ? amount : 0,
                        giay: selectedType == "Giấy" ? amount : 0,
                        huuCo: selectedType == "Hữu cơ" ? amount : 0,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Lưu thông tin",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== UI HELPERS =====
  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildBox({required Widget child, double height = 50}) {
    return Container(
      height: height,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
