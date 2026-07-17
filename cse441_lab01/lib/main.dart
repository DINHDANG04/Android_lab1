// Tệp: lib/main.dart
import 'package:flutter/material.dart';

// Hàm main() là điểm khởi chạy đầu tiên của mọi ứng dụng Dart/Flutter
void main() {
  runApp(const Lab01WelcomeApp());
}

// StatelessWidget là Widget không thay đổi trạng thái theo thời gian
class Lab01WelcomeApp extends StatelessWidget {
  const Lab01WelcomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp cung cấp khung thiết kế chuẩn Material Design của Google
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Tắt dải băng đỏ "DEBUG" ở góc phải
      title: 'CSE441 Development Passport',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold là bộ khung tiêu chuẩn của một màn hình di động (có AppBar, Body, FAB...)
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DEVELOPMENT PASSPORT',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
        ),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
      ),
      // SafeArea đảm bảo nội dung không bị che khuất bởi tai thỏ (Notch) hay camera nốt ruồi
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            // Column xếp các widget con theo chiều dọc
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Biểu tượng huy hiệu chuyên nghiệp
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.teal, width: 3),
                  ),
                  child: const Icon(
                    Icons.verified_user_rounded,
                    size: 80,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 24),
                // Lời chào mừng cá nhân hóa
                const Text(
                  'Ngô Đình Đăng - MSV: 2251172263',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Khoa Công nghệ Thông tin - Đại học Thủy Lợi\nKhóa học Phát triển ứng dụng Mobile (CSE441)',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 32),
                // Thẻ thông tin trạng thái môi trường
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.rocket_launch_rounded,
                          color: Colors.orange,
                          size: 32,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Môi trường Flutter 3.19+',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Đã sẵn sàng chinh phục 15 bài thực hành!',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}