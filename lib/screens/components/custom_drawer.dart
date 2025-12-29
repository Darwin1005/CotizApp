import 'package:cotiza_app/screens/auth/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CustomDrawer extends StatefulWidget {
  final String currentRoute;
  const CustomDrawer({super.key, required this.currentRoute});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff8b80f8), Color(0xffb4aefa)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Text(
              'CotizApp',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _drawerItem(
            icon: Icons.home,
            text: 'Home',
            selected: widget.currentRoute == '/home',
            onTap: () {
              _goTo(context, '/home');
            },
          ),
          _drawerItem(
            icon: Icons.people,
            text: 'Clientes',
            selected: widget.currentRoute == '/clientes',

            onTap: () {
              _goTo(context, '/clientes');
            },
          ),
          _drawerItem(
            icon: Icons.gif_box,
            text: 'Productos',
            selected: widget.currentRoute == '/productos',

            onTap: () {
              _goTo(context, '/productos');
            },
          ),
          _drawerItem(
            // icono de una hoja de cálculo
            icon: Icons.receipt,
            text: 'Cotizaciones',
            selected: widget.currentRoute == '/cotizaciones',

            onTap: () {
              Navigator.of(context).pop();
            },
          ),

          const Spacer(),

          const Divider(),

          // LOGOUT
          _drawerItem(
            icon: Icons.logout,
            selected: false,
            text: 'Cerrar sesión',

            onTap: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String text,
    required bool selected,
    VoidCallback? onTap,
  }) {
    const activeColor = Color(0xff8b80f8);
    const inactiveColor = Color(0xff6e6e80);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: selected ? activeColor : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(
                icon,
                size: 22,
                color: selected ? Colors.white : inactiveColor,
              ),
              const SizedBox(width: 16),
              Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : inactiveColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _goTo(BuildContext context, String route) {
    Navigator.pop(context);

    if (widget.currentRoute == route) return;

    Navigator.pushReplacementNamed(context, route);
  }
}
