import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cotiza_app/screens/auth/login.dart';
import 'package:cotiza_app/screens/components/custom_drawer.dart';
import 'package:cotiza_app/viewmodel/auth_viewmodel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final viewModel = AuthViewModel();
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return Scaffold(
      drawer: const CustomDrawer(currentRoute: '/home'),
      appBar: AppBar(title: Text('Dashboard de $uid')),
      body: FutureBuilder(
        future: FirebaseFirestore.instance.collection('users').doc(uid).get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('No hay datos'));
          }
          final data = snapshot.data!.data() as Map<String, dynamic>;
          final name = data['name'] as String;
          final email = data['email'] as String;
          return Column(
            children: [
              Center(child: Text('Hola $name $email')),
              ElevatedButton(
                onPressed: () async {
                  await viewModel.logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Logout'),
              ),
            ],
          );
        },
      ),
    );
  }
}
