import 'package:flutter/material.dart';

// Kita pakai StatefulWidget, sama seperti ProdukForm 
class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil data 
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    // Bersihkan controller 
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Login'),
        backgroundColor: Colors.blue, 
      ),
      body: SingleChildScrollView( // 
        child: Padding(
          padding: const EdgeInsets.all(20.0), // 
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch, // 
            children: [
              const SizedBox(height: 40),

              // Icon biar "menarik"
              const Icon(Icons.login, size: 100, color: Colors.blue),

              const SizedBox(height: 40),

              // 1. Field Username 
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(), // Pakai border biar rapi
                  prefixIcon: Icon(Icons.person),
                ),
              ),

              const SizedBox(height: 20),

              // 2. Field Password 
              TextField(
                controller: _passwordController,
                obscureText: true, // Ini untuk menyembunyikan password
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),

              const SizedBox(height: 30),

              // 3. Tombol Login 
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  // Aksi saat tombol ditekan 
                  String username = _usernameController.text;
                  String password = _passwordController.text;

                  // Tampilkan di konsol debug 
                  print('Username: $username');
                  print('Password: $password');

                  // Tampilkan dialog pop-up (biar keren)
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Login Info'),
                        content: Text('Selamat datang, $username!'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK'),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text('Login', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}