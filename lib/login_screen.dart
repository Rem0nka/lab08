import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController loginController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.lock, size: 80, color: Colors.white),
                const SizedBox(height: 30),

                // Login
                TextFormField(
                  controller: loginController,
                  decoration: const InputDecoration(labelText: "Логін"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Введіть логін";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Password
                TextFormField(
                  controller: passController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Пароль"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Введіть пароль";
                    }
                    if (value.length < 6) {
                      return "Мінімум 6 символів";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // авторизація
                    }
                  },
                  child: const Text("Увійти"),
                ),
                const SizedBox(height: 10),

                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/recover'),
                  child: const Text("Забули пароль?"),
                ),
                const SizedBox(height: 10),

                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/signup'),
                  child: const Text("Створити акаунт"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
