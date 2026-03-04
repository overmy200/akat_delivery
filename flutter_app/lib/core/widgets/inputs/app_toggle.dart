import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Delivery App Design System - Toggle Switch
/// สวิตช์เปิดปิด (Toggle Switch)
class AppToggle extends StatelessWidget {
  const AppToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.enabled = true,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Switch(
          value: value,
          onChanged: enabled ? onChanged : null,
        ),
        if (label != null) ...[
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ),
        ],
      ],
    );
  }
}
