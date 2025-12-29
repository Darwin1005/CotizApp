import 'package:cotiza_app/firebase_options.dart';
import 'package:cotiza_app/screens/auth/auth_gate.dart';
import 'package:cotiza_app/screens/auth/login.dart';
import 'package:cotiza_app/screens/home/client/client_screen.dart';
import 'package:cotiza_app/screens/home/dashboard.dart';
import 'package:cotiza_app/screens/home/product/product_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AuthGate(),
      routes: {
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const DashboardScreen(),
        '/clientes': (_) => const ClienteScreen(),
        '/productos': (_) => const ProductScreen(),
        // '/cotizaciones': (_) => const CotizacionesScreen(),
      },
    );
  }
}
