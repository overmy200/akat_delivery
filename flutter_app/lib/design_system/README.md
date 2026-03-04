# Delivery App Design System

Visual Identity & Component Library สำหรับแอป Delivery

## โครงสร้าง

```
lib/
├── core/
│   ├── theme/           # ธีมและสไตล์
│   │   ├── app_colors.dart
│   │   ├── app_spacing.dart
│   │   ├── app_theme.dart
│   │   └── app_typography.dart
│   └── widgets/         # คอมโพเนนต์
│       ├── app_bar/
│       ├── bottom_nav/
│       ├── buttons/
│       ├── cards/
│       ├── icons/
│       └── inputs/
└── design_system/
    └── design_system_screen.dart   # หน้าสาธิต Design System
```

## การใช้งาน

### Theme
```dart
MaterialApp(
  theme: AppTheme.lightTheme,
  ...
)
```

### Colors
```dart
import 'package:flutter_app/core/theme/app_colors.dart';

Container(color: AppColors.primary)
```

### Buttons
```dart
AppButton(
  label: 'ปุ่มหลัก',
  onPressed: () {},
  variant: AppButtonVariant.primary, // primary | secondary | outline
)
```

### Form Inputs
```dart
AppTextField(label: 'ชื่อ', hint: 'กรอกชื่อ')
AppToggle(label: 'เปิด', value: value, onChanged: onChanged)
AppRadioGroup(value: value, onChanged: onChanged, items: [...])
```

### Cards
```dart
RestaurantCard(
  title: 'ร้านอาหาร',
  subtitle: 'อาหารไทย • 15-20 นาที',
  rating: 4.8,
  badge: 'แนะนำ',
)
```

### Navigation
```dart
AppAppBar(title: 'หัวข้อ', onBackPressed: () {})
AppBottomNav(currentIndex: index, onTap: (i) => ...)
```

## ดู Design System

จาก Splash screen กด "ดู Design System" หรือไปที่ route `/design-system`
