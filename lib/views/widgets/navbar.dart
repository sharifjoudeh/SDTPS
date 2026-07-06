import 'package:flutter/material.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: (int value) {
        setState(() => selectedIndex = value);
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.smartphone_outlined, color: Colors.teal),
          label: 'Smart Services',
        ),
        NavigationDestination(
          icon: Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(Icons.window, size: 40, color: Colors.teal),
          ),
          label: '',
        ),
        NavigationDestination(
          icon: Icon(Icons.message, color: Colors.teal),
          label: 'Contact Us',
        ),
      ],
    );
  }
}