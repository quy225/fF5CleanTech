import 'dart:async';

import 'package:flutter/material.dart';

class SubmitEventScreen extends StatefulWidget {
  const SubmitEventScreen({super.key});

  @override
  State<SubmitEventScreen> createState() => _SubmitEventScreenState();
}

class _SubmitEventScreenState extends State<SubmitEventScreen> {
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final descController = TextEditingController();

  bool isValid = false;
  bool isLoading = false;
  bool pickedImage = false;

  @override
  void initState() {
    super.initState();
    nameController.addListener(_validate);
    descController.addListener(_validate);

    // 🔥 fake auto fill
    Future.delayed(const Duration(milliseconds: 500), () {
      nameController.text = "Nguyễn Văn A";
      addressController.text = "Đà Nẵng";
    });
  }

  void _validate() {
    setState(() {
      isValid =
          nameController.text.isNotEmpty && descController.text.isNotEmpty;
    });
  }

  Future<void> _submit() async {
    if (!isValid) return;

    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() => isLoading = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Gửi bài thành công 🎉")));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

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
              SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "Gửi bài thi",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ===== USER =====
                  Row(
                    children: const [
                      CircleAvatar(radius: 24),
                      SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "0812345xxx",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 14),
                              SizedBox(width: 4),
                              Text("Quận Hải Châu, Đà Nẵng"),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ===== INPUT =====
                  _input("Họ và tên", nameController),
                  _input("Địa chỉ", addressController),
                  _input("Mô tả", descController, maxLines: 6),

                  const SizedBox(height: 12),

                  // ===== IMAGE PICK =====
                  GestureDetector(
                    onTap: () {
                      setState(() => pickedImage = true);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.image),
                          const SizedBox(width: 6),
                          Text(pickedImage ? "Đã chọn ảnh" : "Chọn ảnh"),
                        ],
                      ),
                    ),
                  ),

                  if (pickedImage)
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      height: 120,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey[400],
                      ),
                      child: const Center(child: Text("Preview ảnh")),
                    ),

                  const SizedBox(height: 40),

                  // ===== SUBMIT =====
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: isValid && !isLoading ? _submit : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isValid
                            ? const Color(0xFF7B4A2F)
                            : Colors.grey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Gửi",
                              style: TextStyle(color: Colors.white),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== INPUT =====
  Widget _input(
    String hint,
    TextEditingController controller, {
    int maxLines = 1,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(14),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
