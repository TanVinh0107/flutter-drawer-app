import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  bool showPass = false;
  bool showConfirmPass = false;

  InputDecoration inputDecoration({
    required String label,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xff3e46c8)),
      suffixIcon: suffix,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xff3e46c8),
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6eefe),
      appBar: AppBar(
        backgroundColor: const Color(0xff3e46c8),
        title: const Text("Bài 5.1 - Form Đăng ký"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: inputDecoration(
                  label: "Họ tên",
                  icon: Icons.person,
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Nhập họ tên" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: emailController,
                decoration: inputDecoration(
                  label: "Email",
                  icon: Icons.email,
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Nhập email" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: passController,
                obscureText: !showPass,
                decoration: inputDecoration(
                  label: "Mật khẩu",
                  icon: Icons.lock,
                  suffix: IconButton(
                    icon: Icon(
                      showPass ? Icons.visibility : Icons.visibility_off,
                      color: const Color(0xff3e46c8),
                    ),
                    onPressed: () {
                      setState(() => showPass = !showPass);
                    },
                  ),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Nhập mật khẩu" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: confirmPassController,
                obscureText: !showConfirmPass,
                decoration: inputDecoration(
                  label: "Xác nhận mật khẩu",
                  icon: Icons.lock,
                  suffix: IconButton(
                    icon: Icon(
                      showConfirmPass
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: const Color(0xff3e46c8),
                    ),
                    onPressed: () {
                      setState(
                          () => showConfirmPass = !showConfirmPass);
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Xác nhận mật khẩu";
                  }
                  if (value != passController.text) {
                    return "Mật khẩu không khớp";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Đăng ký thành công"),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.person_add),
                label: const Text(
                  "Đăng ký",
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff3e46c8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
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
