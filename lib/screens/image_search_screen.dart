//DONE

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/blue_page_header.dart';
import 'trash_detail_screen.dart';

class ImageSearchScreen extends StatelessWidget {
  const ImageSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BluePageHeader(
            title: 'Tìm kiếm trạm nước bằng hình ảnh',
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final side =
                            constraints.maxWidth < constraints.maxHeight
                            ? constraints.maxWidth * 0.92
                            : constraints.maxHeight * 0.82;
                        return Center(
                          child: Container(
                            width: side,
                            height: side,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 20,
                                  offset: Offset(0, 8),
                                  color: Color(0x33000000),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  // 👉 nền tối giống camera
                                  Container(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      255,
                                      255,
                                    ),
                                  ),

                                  // 👉 grid camera (giống app chụp ảnh)
                                  Column(
                                    children: List.generate(
                                      3,
                                      (_) => Expanded(
                                        child: Row(
                                          children: List.generate(
                                            3,
                                            (_) => Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Colors.white
                                                        .withOpacity(0.2),
                                                    width: 0.5,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // 👉 viền focus
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.primary,
                                        width: 3,
                                      ),
                                    ),
                                  ),

                                  // 👉 icon camera ở giữa
                                  const Center(
                                    child: Icon(
                                      Icons.camera_alt,
                                      size: 60,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Đặt ảnh trạm / biển báo vào giữa khung',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size.fromHeight(48),
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TrashDetailScreen(),
                        ),
                      );
                    },
                    child: const Text('Tải ảnh lên'),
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
