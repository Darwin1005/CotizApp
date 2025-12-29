import 'dart:io';

import 'package:cotiza_app/screens/home/dashboard.dart';
import 'package:cotiza_app/viewmodel/auth_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _showPassword = true;
  bool _isLoading = false;
  File? _firma;

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final roleCtrl = TextEditingController();
  final viewModel = AuthViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,

        title: const Text(
          'Registro',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TEXTO INFO
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Los datos ingresados se usarán para generar tus cotizaciones.",
                style: TextStyle(fontSize: 14),
              ),
            ),

            const SizedBox(height: 24),

            // NOMBRE + CARGO
            Row(
              children: [
                Expanded(
                  child: _input(
                    label: 'Nombre completo',
                    controller: nameCtrl,
                    hint: 'Juan Pérez',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _input(
                    label: 'Cargo',
                    hint: 'Vendedor',
                    controller: roleCtrl,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // EMAIL
            _input(
              label: 'Correo electrónico',
              hint: 'correo@empresa.com',
              keyboardType: TextInputType.emailAddress,
              controller: emailCtrl,
            ),

            const SizedBox(height: 20),

            // PASSWORD
            _input(
              label: 'Contraseña',
              obscure: _showPassword,
              showToggle: true,
              controller: passwordCtrl,
              onToggle: () {
                setState(() {
                  _showPassword = !_showPassword;
                });
              },
            ),

            const SizedBox(height: 20),

            // SUBIR IMAGEN
            InkWell(
              onTap: _pickFirma,
              borderRadius: BorderRadius.circular(12),

              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      _firma == null ? Icons.image : Icons.check_circle,
                      color: _firma == null ? Colors.blueAccent : Colors.green,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      _firma == null ? 'Subir firma' : 'Cambiar firma',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // BOTÓN REGISTRAR
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 156, 154, 255),
                  foregroundColor: const Color.fromARGB(255, 0, 0, 0),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () async {
                  setState(() {
                    _isLoading = true;
                  });
                  if (_firma == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Debes subir tu firma')),
                    );
                    setState(() {
                      _isLoading = false;
                    });
                    return;
                  }
                  final ok = await viewModel.registerUser(
                    name: nameCtrl.text,
                    email: emailCtrl.text,
                    password: passwordCtrl.text,
                    role: roleCtrl.text,
                    firma: _firma!,
                  );
                  if (!mounted) return;
                  if (ok) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DashboardScreen(),
                      ),
                      (route) => false,
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Error al registrar')),
                    );
                    setState(() {
                      _isLoading = false;
                    });
                    print(viewModel.error);
                  }
                },

                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(),
                      )
                    : Text('Registrar', style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 20),

            // GOOGLE
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: Image.asset(
                  'assets/img/logoG.png', // opcional
                  height: 24,
                ),
                label: const Text(
                  'Continuar con Google',
                  style: TextStyle(fontSize: 16),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
              ),
            ),

            const SizedBox(height: 24),

            // YA TENGO CUENTA
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Ya tengo cuenta',
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 INPUT REUTILIZABLE
  Widget _input({
    required String label,
    String? hint,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
    VoidCallback? onToggle,
    bool showToggle = false,
    TextEditingController? controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextField(
          obscureText: obscure,
          keyboardType: keyboardType,
          // poner el controller de acuerdo a cada campo
          controller: controller,

          decoration: InputDecoration(
            hintText: hint,
            filled: true,

            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 16,
            ),
            suffixIcon: showToggle
                ? IconButton(
                    onPressed: onToggle,
                    icon: Icon(
                      obscure ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  Future<void> _pickFirma() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _firma = File(pickedFile.path);
      });
    }
  }
}
