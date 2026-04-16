import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller để lấy dữ liệu người dùng nhập vào
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng nhập'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Tạo khoảng cách với viền màn hình
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Căn giữa theo chiều dọc
          children: [
            // Ô nhập Email
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(), // Tạo viền bao quanh ô nhập
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 16), // Khoảng trống giữa 2 ô

            // Ô nhập Mật khẩu
            TextField(
              controller: _passwordController,
              obscureText: true, // Ẩn ký tự mật khẩu (thành dấu chấm)
              decoration: const InputDecoration(
                labelText: 'Mật khẩu',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 24),

            // Nút Đăng nhập
            SizedBox(
              width: double.infinity, // Nút bấm rộng bằng màn hình
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Nơi viết logic kiểm tra tài khoản, gọi API...
                  String email = _emailController.text;
                  String password = _passwordController.text;
                  print('Email: $email, Pass: $password'); 
                },
                child: const Text(
                  'Đăng nhập',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}