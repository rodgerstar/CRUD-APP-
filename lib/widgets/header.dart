import 'package:flutter/material.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 4,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF5F368D)),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: const Text(
        'Plezo',
        style: TextStyle(
          color: Color(0xFF5F368D),
          fontWeight: FontWeight.bold,
          fontSize: 20,
          fontFamily: 'Roboto',
        ),
      ),
      centerTitle: true, // Center the title
      actions: [
        IconButton(
          icon: const Icon(Icons.logout, color: Color(0xFF5F368D)),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/login');
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}