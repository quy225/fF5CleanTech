import 'dart:async';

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
  String selectedLocation = "Nguyễn Văn Linh";

  bool isValid = false;
  bool isLoading = false;

  final locations = [
    "Nguyễn Văn Linh",
    "Hải Châu",
    "Sơn Trà",
    "Ngũ Hành Sơn",
    "Liên Chiểu",
    "Cẩm Lệ",
  ];

  @override
  void initState() {
    super.initState();
    amountController.addListener(_validate);
  }

  void _validate() {
    final value = double.tryParse(amountController.text);
    setState(() {
      isValid = value != null && value > 0;
    });
  }

  // ===== AI GỢI Ý =====
  void _autoDetectType(String text) {
    if (text.toLowerCase().contains("lon")) {
      setState(() => selectedType = "Kim loại");
    } else if (text.toLowerCase().contains("giấy")) {
      setState(() => selectedType = "Giấy");
    } else if (text.toLowerCase().contains("rau")) {
      setState(() => selectedType = "Hữu cơ");
    }
  }

  Future<void> _submit() async {
    if (!isValid) return;

    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    double amount = double.tryParse(amountController.text) ?? 0;

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StatsScreen(
          nhua: selectedType.contains("Nhựa") ? amount : null,
          kimLoai: selectedType == "Kim loại" ? amount : null,
          giay: selectedType == "Giấy" ? amount : null,
          huuCo: selectedType == "Hữu cơ" ? amount : null,
        ),
      ),
    );
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        backgroundColor: const Color(0xFF2D8CF0),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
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
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isValid ? Colors.green : Colors.red,
                      ),
                    ),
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

            // ===== ĐỊA ĐIỂM (UPGRADE) =====
            _buildLabel("Địa điểm"),
            _buildBox(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedLocation,
                  isExpanded: true,
                  items: locations
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text("Trạm thu gom $e"),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => selectedLocation = value!);
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ===== GHI CHÚ =====
            _buildLabel("Ghi chú"),
            _buildBox(
              height: 100,
              child: TextField(
                controller: noteController,
                onChanged: _autoDetectType,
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
                  backgroundColor: isValid
                      ? const Color(0xFF2D8CF0)
                      : Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: isValid && !isLoading ? _submit : null,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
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
