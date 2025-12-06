import 'package:flutter/material.dart';

class RecoverScreen extends StatefulWidget {
  const RecoverScreen({super.key});

  @override
  State<RecoverScreen> createState() => _RecoverScreenState();
}

class _RecoverScreenState extends State<RecoverScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController loginController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Відновлення паролю")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.key, size: 80, color: Colors.white),
                const SizedBox(height: 30),

                TextFormField(
                  controller: loginController,
                  decoration: const InputDecoration(
                    labelText: "Логін або email",
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Введіть логін або email";
                    }
                    if (!value.contains("@")) {
                      return "Невірний формат email";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {}
                  },
                  child: const Text("Скинути пароль"),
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
