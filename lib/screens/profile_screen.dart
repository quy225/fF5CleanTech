//DONE
import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/event_registered_screen.dart';

import 'change_password_screen.dart';
import 'edit_profile_screen.dart';
import 'event_community_screen.dart';
import 'loading_screen_wrapper.dart';
import 'rating_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String username;
  final VoidCallback onLogout;

  const ProfileScreen({
    super.key,
    required this.username,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // 🔥 HEADER + CARD CHỒNG LÊN
          Stack(
            clipBehavior: Clip.none,
            children: [
              // HEADER
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: Image.asset(
                  'assets/images/bannerprofile.png',
                  width: double.infinity,
                  height: 260,
                  fit: BoxFit.cover,
                ),
              ),

              // CARD
              Positioned(
                bottom: -40,
                left: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 6),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(radius: 26),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            username,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const Text("+84812345678"),
                        ],
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EditProfileScreen(),
                            ),
                          );
                        },
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const EditProfileScreen(),
                              ),
                            );
                          },
                          child: const Icon(Icons.arrow_forward_ios, size: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 50),

          // 🔥 SECTION 1
          _section(
            title: "Quản lý cá nhân",
            items: [
              _item(
                "Bài viết cộng đồng",
                Icons.groups,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EventCommunityScreen(),
                    ),
                  );
                },
              ),
              _item(
                "Sự kiện đã đăng kí",
                Icons.confirmation_num,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EventRegisteredScreen(),
                    ),
                  );
                },
              ),

              _item("Điều khoản dịch vụ", Icons.groups),
              _item("Cá nhân hóa", Icons.credit_card),
            ],
          ),

          const SizedBox(height: 12),

          _section(
            items: [
              _item(
                "Đánh giá",
                Icons.star,
                iconColor: Colors.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RatingScreen()),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 12),

          _section(
            title: "Quản lý tài khoản",
            items: [
              _item(
                "Đổi mật khẩu",
                Icons.lock,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ChangePasswordScreen(),
                    ),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 🔥 LOGOUT
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: () {
                onLogout(); // reset session

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoadingScreenWrapper(),
                  ),
                  (route) => false,
                );
              },
              child: const Row(
                children: [
                  Icon(Icons.logout, color: Colors.red),
                  SizedBox(width: 8),
                  Text(
                    "Đăng xuất",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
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

  // 🔥 SECTION BOX
  Widget _section({String? title, required List<Widget> items}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: Column(
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ),
            ),
          ...items,
        ],
      ),
    );
  }

  // 🔥 ITEM
  Widget _item(
    String text,
    IconData icon, {
    Color iconColor = Colors.black,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 10),
            Expanded(child: Text(text)),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.red),
          ],
        ),
      ),
    );
  }
}
