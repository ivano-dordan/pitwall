import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Home tab. Placeholder for now; the race card and countdown come in step 2.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('HOME', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Next race card comes here',
              style: TextStyle(color: context.colors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
