//DONE

import 'package:flutter/material.dart';

const _kBrown = Color(0xFF7B4A2F);

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: Column(
        children: [
          // HEADER
          Stack(
            children: [
              Image.asset(
                'assets/images/bannerprofile.png',
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 40,
                left: 10,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
              ),
              const Positioned(
                top: 50,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "Sửa thông tin cá nhân",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 90),

          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              // FORM
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 56),
                padding: const EdgeInsets.fromLTRB(
                  16,
                  60,
                  16,
                  16,
                ), // 🔥 chừa chỗ cho avatar
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE3DF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _field("Họ và tên", "0812345xxx"),
                    _field("Số điện thoại", "+84 0812345678"),
                    _field("Email", "quy@gmail.com"),

                    const SizedBox(height: 36),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 16),
                          SizedBox(width: 6),
                          Text("Xóa tài khoản"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _kBrown,
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Cập nhật",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 🔥 AVATAR CHỒNG LÊN
              Positioned(
                top: -50,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade200,
                  ),
                  child: const CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _field(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: TextEditingController(text: value),
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
