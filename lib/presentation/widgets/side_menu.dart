import 'package:flutter/material.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF11151B),
      child: ListView(
        children: [
          const DrawerHeader(
            child: Center(
              child: Text(
                'CRYPTOVISION',
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
          _MenuItem(icon: Icons.dashboard_outlined, title: 'Dashboard', isActive: true, onTap: () {}),
          _MenuItem(icon: Icons.bar_chart_outlined, title: 'Análisis IA', onTap: () {}),
          _MenuItem(icon: Icons.account_balance_wallet_outlined, title: 'Cartera', onTap: () {}),
          _MenuItem(icon: Icons.settings_outlined, title: 'Configuración', onTap: () {}),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    this.isActive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: isActive ? Colors.blueAccent : Colors.grey),
      title: Text(
        title,
        style: TextStyle(color: isActive ? Colors.white : Colors.grey),
      ),
      onTap: onTap,
      selected: isActive,
      selectedTileColor: Colors.blueAccent.withOpacity(0.1),
    );
  }
}
