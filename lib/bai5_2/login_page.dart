import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'user_info_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool showPass = false;
  bool isLoading = false;

  InputDecoration inputStyle({
    required String label,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.black87),
      suffixIcon: suffix,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Future<void> loginDummyJson() async {
    setState(() => isLoading = true);

    try {
      final url = Uri.parse("https://dummyjson.com/auth/login");

      final res = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": usernameController.text.trim(),
          "password": passwordController.text.trim(),
        }),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        final accessToken = data["accessToken"];
        if (accessToken == null) {
          throw Exception("API không trả về accessToken");
        }

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => UserInfoPage(user: data),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Sai tài khoản hoặc mật khẩu")),
        );
      }
    } catch (e) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Lỗi đăng nhập"),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Đóng"),
            )
          ],
        ),
      );
    }

    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: const Text(
          "Bài 5.2 - Đăng nhập API",
          style: TextStyle(color: Colors.white, fontSize: 19),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: usernameController,
                decoration: inputStyle(
                  label: "Tên người dùng",
                  icon: Icons.person,
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Nhập username" : null,
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: passwordController,
                obscureText: !showPass,
                decoration: inputStyle(
                  label: "Mật khẩu",
                  icon: Icons.lock,
                  suffix: IconButton(
                    icon: Icon(
                      showPass ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() => showPass = !showPass);
                    },
                  ),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Nhập mật khẩu" : null,
              ),
              const SizedBox(height: 25),

              ElevatedButton.icon(
                onPressed: isLoading
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          loginDummyJson();
                        }
                      },
                icon: const Icon(Icons.login, color: Colors.white),
                label: Text(
                  isLoading ? "Đang xử lý..." : "Đăng nhập",
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 35,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
