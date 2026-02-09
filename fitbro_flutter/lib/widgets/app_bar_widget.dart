import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FitBroAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showLogo;
  final bool showBack;
  final List<Widget>? actions;
  final VoidCallback? onBack;

  const FitBroAppBar({
    super.key,
    this.title,
    this.showLogo = false,
    this.showBack = false,
    this.actions,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.chevron_left, size: 28),
              onPressed: onBack ?? () => Navigator.of(context).pop(),
            )
          : showLogo
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.fitness_center,
                          color: AppColors.primary, size: 24),
                      const SizedBox(width: 4),
                      const Text(
                        'Logo',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                )
              : null,
      title: title != null
          ? Row(
              children: [
                if (showBack) ...[
                  Text(title!),
                ] else ...[
                  Text(title!),
                ],
              ],
            )
          : null,
      actions: actions ??
          [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {},
            ),
          ],
      elevation: 0.5,
      surfaceTintColor: Colors.transparent,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
