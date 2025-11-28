# Flutter Conversion Guide

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── app.dart                     # Main app widget (converted from App.tsx)
├── models/
│   └── types.dart              # Enums and data models
├── utils/
│   ├── colors.dart             # Color palette
│   ├── spacing.dart            # Spacing, fonts, borders
│   └── icons.dart              # Icon mappings
├── components/
│   └── ui/                     # All UI components
│       ├── page.dart
│       ├── button.dart
│       ├── card.dart
│       ├── input.dart
│       ├── textarea.dart
│       ├── select.dart
│       ├── toast.dart
│       ├── bottom_sheet.dart
│       ├── header.dart
│       ├── badge.dart
│       ├── switch.dart
│       └── segmented_control.dart
├── screens/                     # All screen widgets
│   ├── onboarding_welcome_screen.dart
│   ├── onboarding_activate_account_screen.dart
│   ├── onboarding_verify_otp_screen.dart
│   ├── onboarding_create_password_screen.dart
│   ├── onboarding_success_screen.dart
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── payroll_screen.dart
│   ├── time_hr_screen.dart
│   ├── profile_screen.dart
│   └── approvals_screen.dart
└── services/
    └── gemini_service.dart     # API services
```

## Conversion Patterns

### 1. React useState → Flutter setState
```dart
// React
const [value, setValue] = useState('');

// Flutter
String value = '';
setState(() => value = newValue);
```

### 2. React Props → Dart Constructor
```dart
// React
interface Props { onNext: () => void; }

// Flutter
class Widget extends StatelessWidget {
  final VoidCallback onNext;
  const Widget({required this.onNext});
}
```

### 3. Tailwind Classes → Flutter Styling
```dart
// React: className="bg-psy-green rounded-xl p-4"
// Flutter:
Container(
  padding: EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: PsyColors.psyGreen,
    borderRadius: BorderRadius.circular(12),
  ),
)
```

### 4. React Animations → Flutter Animate
```dart
// React: framer-motion
// Flutter: flutter_animate package
widget.animate().fadeIn().slideX()
```

### 5. React Icons → Material Icons
```dart
// Use PsyIcons utility for icon mappings
Icon(PsyIcons.home, size: 24)
```

## Color Mapping

- `psy-green`: `Color(0xFF3BB16A)`
- `psy-text`: `Color(0xFF1F2937)` (gray-800)
- `psy-gray`: `Color(0xFF6B7280)` (gray-500)
- `psy-bg`: `Color(0xFFF3F4F6)` (gray-100)
- `psy-surface`: `Color(0xFFFFFFFF)` (white)

## Spacing Scale

- `xs`: 4px
- `sm`: 8px
- `md`: 16px
- `lg`: 24px
- `xl`: 32px

## Border Radius

- `sm`: 8px
- `md`: 12px
- `lg`: 16px
- `xl`: 20px
- `xxl`: 24px
- `card`: 20px
- `button`: 12px
- `input`: 12px
- `bottomSheet`: 28px

## Remaining Work

1. Complete all screen conversions following the pattern in `onboarding_welcome_screen.dart`
2. Convert `App.tsx` to `app.dart` with navigation
3. Convert `geminiService.ts` to `gemini_service.dart`
4. Test all screens match React version pixel-perfect
5. Build APK release

## Key Dependencies

- `flutter_animate`: For animations matching framer-motion
- `provider`: For state management
- `google_generative_ai`: For Gemini service
- `camera`: For biometric clock in/out
- `image_picker`: For document uploads

