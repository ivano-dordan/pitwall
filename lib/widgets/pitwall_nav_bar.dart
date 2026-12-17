import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Bottom navigation with 3 tabs: Home, Predict, Profile.
///
/// A normal Material [NavigationBar] (colours come from navigationBarTheme
/// in app_theme.dart), plus two design details:
///  - a 1px divider line on top of the whole bar
///  - a 3px red bar on top of the selected tab
class PitWallNavBar extends StatelessWidget {
  const PitWallNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  static const int _tabCount = 3;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.divider)),
      ),
      // LayoutBuilder tells us how wide the bar is, so we know
      // where to put the red indicator (each tab is width / 3).
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = constraints.maxWidth / _tabCount;

          return Stack(
            children: [
              NavigationBar(
                selectedIndex: selectedIndex,
                onDestinationSelected: onTabSelected,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.flag_outlined),
                    label: 'Predict',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    label: 'Profile',
                  ),
                ],
              ),
              // Red indicator bar on top of the selected tab.
              Positioned(
                top: 0,
                left: tabWidth * selectedIndex,
                width: tabWidth,
                height: 3,
                child: ColoredBox(color: colors.primary),
              ),
            ],
          );
        },
      ),
    );
  }
}
