import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  // Fungsi helper untuk dekorasi input agar seragam
  InputDecoration _inputStyle(String label, String hint, IconData icon) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.green),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.green, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan Stack untuk background gradient agar lebih estetik
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Color(0xFF055F9F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Ikon besar di bagian atas
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.shield, size: 60, color: Colors.green),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'SUNDA EMPIRE',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                  const Text(
                    'Registrasi Karakter Baru',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 30),
                  
                  // Card untuk membungkus form agar terlihat terpisah dari background
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _nameController,
                            decoration: _inputStyle("Nama", "Nama Terkenal anda", Icons.person),
                            validator: (value) => (value == null || value.isEmpty) ? "Nama tidak boleh kosong" : null,
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _passwordController,
                            obscureText: true,
                            decoration: _inputStyle("Password", "Password Rahasia", Icons.lock),
                            validator: (value) => (value == null || value.length < 8) ? "Minimal 8 karakter" : null,
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _levelController,
                            keyboardType: TextInputType.number,
                            decoration: _inputStyle("Level", "Contoh: 1, 2, 10", Icons.trending_up),
                            validator: (value) {
                              if (value == null || value.isEmpty) return "Level harus diisi";
                              if (int.tryParse(value) == null) return "Harus angka";
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _rankController,
                            decoration: _inputStyle("Rank", "Contoh: A, B, SS", Icons.workspace_premium),
                            validator: (value) {
                              if (value == null || value.isEmpty) return "Rank harus diisi";
                              for (int i = 0; i < value.length; i++) {
                                String char = value[i].toLowerCase();
                                if (!(char.compareTo('a') >= 0 && char.compareTo('z') <= 0) && char != ' ') {
                                  return "Hanya boleh huruf";
                                }
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _jobController,
                            decoration: _inputStyle("Job", "Input Your Job..", Icons.person_pin),
                            validator: (value) => (value == null || value.isEmpty) ? "Job harus diisi" : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Tombol dengan style yang lebih mencolok
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 5,
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pushNamed(
                            context,
                            "/", 
                            arguments: {
                              "name": _nameController.text,
                              "level": int.tryParse(_levelController.text) ?? 0,
                              "rank": _rankController.text,
                              "job": _jobController.text,
                            },
                          );
                        }
                      }, 
                      child: const Text(
                        'MULAI PETUALANGAN',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}