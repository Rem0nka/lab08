import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Реєстрація")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.person_add, size: 80, color: Colors.white),
                const SizedBox(height: 30),

                // Name
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Ім'я"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Введіть ім'я";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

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
                      return "Пароль занадто короткий";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {}
                  },
                  child: const Text("Зареєструватися"),
                ),

                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Повернутись на логін"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
