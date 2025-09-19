import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 250, // Increased width to accommodate text
      child: Container(
        margin: const EdgeInsets.only(top: kToolbarHeight),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.grey[200]!, Colors.grey[300]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            _buildMenuItem(
              context,
              icon: Icons.home,
              label: 'Dashboard',
              route: '/dashboard',
            ),
            _buildMenuItem(
              context,
              icon: MdiIcons.truck,
              label: 'Transport Management',
              route: '/vehicles',
            ),
            _buildMenuItem(
              context,
              icon: Icons.monetization_on,
              label: 'Sales',
              route: '/sales',
            ),
            const Spacer(),
            _buildCloseButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context,
      {required IconData icon, required String label, required String route}) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF5F368D), size: 28),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          fontFamily: 'Roboto',
          color: Color(0xFF5F368D),
        ),
      ),
      onTap: () {
        Navigator.pushReplacementNamed(context, route);
      },
    );
  }

  Widget _buildCloseButton(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.close, color: Color(0xFF5F368D), size: 28),
      title: const Text(
        'Close Sidebar',
        style: TextStyle(
          fontSize: 16,
          fontFamily: 'Roboto',
          color: Color(0xFF5F368D),
        ),
      ),
      onTap: () {
        Scaffold.of(context).closeDrawer();
      },
    );
  }
}