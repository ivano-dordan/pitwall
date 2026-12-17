import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Predict tab. Placeholder for now; podium and driver list come in step 3.
class PredictScreen extends StatelessWidget {
  const PredictScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('PREDICT', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Podium and driver list come here',
              style: TextStyle(color: context.colors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
