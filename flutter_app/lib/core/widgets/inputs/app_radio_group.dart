import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Delivery App Design System - Radio Button Group
/// ปุ่มเลือก (Radio Buttons)
class AppRadioGroup<T> extends StatelessWidget {
  const AppRadioGroup({
    super.key,
    required this.value,
    required this.onChanged,
    required this.items,
    this.enabled = true,
  });

  final T value;
  final ValueChanged<T> onChanged;
  final List<AppRadioItem<T>> items;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => RadioListTile<T>(
              value: item.value,
              // ignore: deprecated_member_use
              groupValue: value,
              // ignore: deprecated_member_use
              onChanged: enabled
                  ? (v) {
                      if (v != null) onChanged(v);
                    }
                  : null,
              title: Text(
                item.label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textPrimary,
                    ),
              ),
              activeColor: AppColors.primary,
            ),
          )
          .toList(),
    );
  }
}

class AppRadioItem<T> {
  const AppRadioItem({
    required this.value,
    required this.label,
  });

  final T value;
  final String label;
}
