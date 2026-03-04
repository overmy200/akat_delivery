import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Delivery App Design System - App Bar
/// แถบด้านบน (App Bar)
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.actions,
    this.showBackButton = true,
  });

  final String title;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final bool showBackButton;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: true,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
              color: AppColors.textPrimary,
            )
          : null,
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
      ),
      actions: actions ??
          [
            IconButton(
              icon: const Icon(Icons.more_horiz),
              onPressed: () {},
              color: AppColors.textPrimary,
            ),
          ],
    );
  }
}
