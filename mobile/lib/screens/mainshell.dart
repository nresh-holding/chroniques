import 'package:flutter/material.dart';
import 'package:mobile/screens/actes.dart';
import 'package:mobile/screens/dashboard.dart';
import 'package:mobile/screens/praying.dart';
import 'package:mobile/screens/profil.dart';
import 'package:mobile/screens/promesses.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShell();
}

class _MainShell extends State<MainShell> {
  int currentIndex = 0;

  final List<Widget> _screens = [
    const Dashboard(),
    Actes(),
    const Praying(),
    const Promesses(),
    const Profil()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: _screens,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (int index) {
          setState(() => currentIndex = index);
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.read_more_outlined),
            selectedIcon: Icon(Icons.read_more),
            label: 'Compte rendu',
          ),
          NavigationDestination(
            icon: Icon(Icons.waving_hand_outlined),
            selectedIcon: Icon(Icons.waving_hand),
            label: 'Prieres',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_stories_outlined),
            selectedIcon: Icon(Icons.auto_stories),
            label: 'Promesses',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],

      ),
    );
  }
}