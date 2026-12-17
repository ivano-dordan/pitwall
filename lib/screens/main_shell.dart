import 'package:flutter/material.dart';

import '../widgets/pitwall_nav_bar.dart';
import 'home_screen.dart';
import 'predict_screen.dart';
import 'profile_screen.dart';

/// The app frame: the selected screen on top, the bottom navigation below.
///
/// Stateful because it remembers which tab is selected.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  // Order must match the destinations in PitWallNavBar.
  static const List<Widget> _screens = [
    HomeScreen(),
    PredictScreen(),
    ProfileScreen(),
  ];

  void _onTabSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps all 3 screens alive and only shows one,
      // so a screen keeps its scroll position when you switch tabs.
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: PitWallNavBar(
        selectedIndex: _selectedIndex,
        onTabSelected: _onTabSelected,
      ),
    );
  }
}
