import 'package:flutter/material.dart';
import 'package:nguon_nuoc_sach/screens/event_registered_screen.dart';

import 'change_password_screen.dart';
import 'edit_profile_screen.dart';
import 'event_community_screen.dart';
import 'loading_screen_wrapper.dart';
import 'rating_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String username;
  final VoidCallback onLogout;

  const ProfileScreen({
    super.key,
    required this.username,
    required this.onLogout,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notificationOn = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== HEADER =====
            Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  'assets/images/bannerprofile.png',
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Container(
                  height: 240,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.5),
                        Colors.transparent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),

                // avatar
                Positioned(
                  bottom: -40,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          const CircleAvatar(
                            radius: 42,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 38,
                              child: Icon(Icons.person, size: 40),
                            ),
                          ),

                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const EditProfileScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.edit,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Text(
                        widget.username,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Text(
                        "+84 812345678",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // ===== QUICK SETTING (AUTOMATION) =====
            _section(
              title: "Cài đặt nhanh",
              items: [
                _switchItem(
                  "Thông báo",
                  Icons.notifications,
                  notificationOn,
                  (v) => setState(() => notificationOn = v),
                ),
                _switchItem(
                  "Chế độ tối",
                  Icons.dark_mode,
                  darkMode,
                  (v) => setState(() => darkMode = v),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ===== SECTION 1 =====
            _section(
              title: "Quản lý cá nhân",
              items: [
                _item("Bài viết cộng đồng", Icons.groups, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EventCommunityScreen(),
                    ),
                  );
                }),
                _item("Sự kiện đã đăng kí", Icons.event, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EventRegisteredScreen(),
                    ),
                  );
                }),
                _item("Cá nhân hóa", Icons.tune),
              ],
            ),

            const SizedBox(height: 12),

            _section(
              items: [
                _item("Đánh giá", Icons.star, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RatingScreen()),
                  );
                }),
              ],
            ),

            const SizedBox(height: 12),

            _section(
              title: "Tài khoản",
              items: [
                _item("Đổi mật khẩu", Icons.lock, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ChangePasswordScreen(),
                    ),
                  );
                }),
              ],
            ),

            const SizedBox(height: 20),

            // ===== LOGOUT =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  widget.onLogout();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoadingScreenWrapper(),
                    ),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text("Đăng xuất"),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ===== SECTION =====
  Widget _section({String? title, required List<Widget> items}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(blurRadius: 8, color: Colors.black.withOpacity(0.05)),
        ],
      ),
      child: Column(
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(title, style: const TextStyle(color: Colors.grey)),
              ),
            ),
          ...items,
        ],
      ),
    );
  }

  // ===== ITEM =====
  Widget _item(String text, IconData icon, [VoidCallback? onTap]) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: Colors.blue.withOpacity(0.1),
        child: Icon(icon, color: Colors.blue),
      ),
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
    );
  }

  // ===== SWITCH ITEM =====
  Widget _switchItem(
    String text,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.withOpacity(0.1),
        child: Icon(icon, color: Colors.blue),
      ),
      title: Text(text),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }
}
