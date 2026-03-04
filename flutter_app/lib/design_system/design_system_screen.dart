import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/widgets/app_bar/app_app_bar.dart';
import '../core/widgets/bottom_nav/app_bottom_nav.dart';
import '../core/widgets/buttons/app_button.dart';
import '../core/widgets/cards/restaurant_card.dart';
import '../core/widgets/icons/app_icons.dart';
import '../core/widgets/inputs/app_radio_group.dart';
import '../core/widgets/inputs/app_text_field.dart';
import '../core/widgets/inputs/app_toggle.dart';

/// Delivery App Design System - Showcase Screen
/// คู่มือระบบการออกแบบ (Design System Guide)
class DesignSystemScreen extends StatefulWidget {
  const DesignSystemScreen({super.key});

  @override
  State<DesignSystemScreen> createState() => _DesignSystemScreenState();
}

class _DesignSystemScreenState extends State<DesignSystemScreen> {
  int _selectedNavIndex = 0;
  bool _toggleValue = true;
  String _radioValue = 'immediate';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(
        title: 'คู่มือระบบการออกแบบ',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleSection(),
            const SizedBox(height: 32),
            _buildColorPalette(context),
            const SizedBox(height: 32),
            _buildTypography(context),
            const SizedBox(height: 32),
            _buildButtons(context),
            const SizedBox(height: 32),
            _buildFormInputs(context),
            const SizedBox(height: 32),
            _buildIconography(context),
            const SizedBox(height: 32),
            _buildCardStyles(context),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _selectedNavIndex,
        onTap: (index) => setState(() => _selectedNavIndex = index),
      ),
    );
  }

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Delivery App Design System',
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Visual Identity & Component Library',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ],
    );
  }

  Widget _buildColorPalette(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(context, 'จานสี', 'Color Palette'),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _ColorSwatch(label: 'Primary', color: AppColors.primary),
            _ColorSwatch(label: 'Success', color: AppColors.success),
            _ColorSwatch(label: 'Warning', color: AppColors.warning),
            _ColorSwatch(label: 'Error', color: AppColors.error),
            _ColorSwatch(label: 'Gray', color: AppColors.gray),
          ],
        ),
      ],
    );
  }

  Widget _buildTypography(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(context, 'ตัวอักษร', 'Typography'),
        const SizedBox(height: 16),
        _TypographySample(
          label: 'Heading (Bold)',
          text: 'พาดหัวขนาดใหญ่',
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: 12),
        _TypographySample(
          label: 'Subheading (Medium)',
          text: 'หัวข้อรองที่เน้นความสำคัญ',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        _TypographySample(
          label: 'Body / Caption (Regular)',
          text: 'รายละเอียดของเนื้อหาที่อ่านง่ายและชัดเจน',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        _TypographySample(
          label: '',
          text: 'คำอธิบายเพิ่มเติมขนาดเล็ก',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildButtons(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(context, 'ปุ่ม', 'Buttons'),
        const SizedBox(height: 16),
        AppButton(
          label: 'ปุ่มหลัก (Primary Button)',
          onPressed: () {},
          variant: AppButtonVariant.primary,
        ),
        const SizedBox(height: 12),
        AppButton(
          label: 'ปุ่มรอง (Secondary Button)',
          onPressed: () {},
          variant: AppButtonVariant.secondary,
        ),
        const SizedBox(height: 12),
        AppButton(
          label: 'ปุ่มเส้นขอบ (Outline Button)',
          onPressed: () {},
          variant: AppButtonVariant.outline,
        ),
      ],
    );
  }

  Widget _buildFormInputs(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(context, 'แบบฟอร์ม', 'Form Inputs'),
        const SizedBox(height: 16),
        AppTextField(
          label: 'ชื่อผู้ใช้',
          hint: 'กรอกชื่อของคุณ',
        ),
        const SizedBox(height: 16),
        AppToggle(
          label: 'เปิดการแจ้งเตือน',
          value: _toggleValue,
          onChanged: (v) => setState(() => _toggleValue = v),
        ),
        const SizedBox(height: 16),
        AppRadioGroup<String>(
          value: _radioValue,
          onChanged: (v) => setState(() => _radioValue = v),
          items: const [
            AppRadioItem(value: 'immediate', label: 'ส่งทันที'),
            AppRadioItem(value: 'schedule', label: 'จองล่วงหน้า'),
          ],
        ),
      ],
    );
  }

  Widget _buildIconography(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(context, 'ไอคอน', 'Iconography'),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.gray50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(AppIcons.home, size: 28, color: AppColors.textPrimary),
              Icon(AppIcons.list, size: 28, color: AppColors.textPrimary),
              Icon(AppIcons.chat, size: 28, color: AppColors.textPrimary),
              Icon(AppIcons.profile, size: 28, color: AppColors.textPrimary),
              Icon(AppIcons.location, size: 28, color: AppColors.textPrimary),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCardStyles(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(context, 'สไตล์การ์ด', 'Card Styles'),
        const SizedBox(height: 16),
        RestaurantCard(
          title: 'ตัวอย่างร้านอาหาร',
          subtitle: 'อาหารไทย • 15-20 นาที',
          rating: 4.8,
          reviewCount: '200+',
          badge: 'แนะนำ',
        ),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String thai, String english) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          thai,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.textHint,
              ),
        ),
        Text(
          english,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
        ),
      ],
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ],
    );
  }
}

class _TypographySample extends StatelessWidget {
  const _TypographySample({
    required this.label,
    required this.text,
    required this.style,
  });

  final String label;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textHint,
                ),
          ),
        if (label.isNotEmpty) const SizedBox(height: 4),
        Text(text, style: style?.copyWith(color: AppColors.textPrimary)),
      ],
    );
  }
}
