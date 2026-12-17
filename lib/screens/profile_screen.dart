import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/theme_provider.dart';
import '../theme/app_colors.dart';

/// Profile tab. Placeholder for now (full design comes in step 4), but the
/// "Dark mode" switch already works so the theme provider can be tested.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'PROFILE',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 24),
              SwitchListTile(
                value: isDark,
                // ref.read: we only call a method, we don't need to listen.
                onChanged: (value) =>
                    ref.read(themeModeProvider.notifier).setDarkMode(value),
                secondary: Icon(
                  isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                  color: context.colors.textMuted,
                ),
                title: const Text('Dark mode'),
                tileColor: context.colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: context.colors.border),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
