# React vs Flutter Comparison Checklist

Use this checklist to verify pixel-perfect matching between React and Flutter versions.

## ✅ Core Infrastructure

- [x] Color system matches (psy-green, psy-text, psy-gray, etc.)
- [x] Spacing scale matches (4, 8, 16, 24, 32px)
- [x] Border radius values match
- [x] Shadow definitions match
- [x] Font sizes match
- [x] Font weights match

## 🎨 UI Components

### Button
- [ ] All variants render correctly (primary, secondary, outline, ghost, danger, danger-light)
- [ ] Loading state matches
- [ ] Disabled state matches
- [ ] Active/pressed state matches (scale 0.95)
- [ ] Shadows match exactly
- [ ] Icon positioning matches

### Input
- [ ] Label styling matches
- [ ] Focus state (border color change) matches
- [ ] Error state (red border/background) matches
- [ ] Placeholder styling matches
- [ ] Right element positioning matches
- [ ] Height (52px) matches

### Card
- [ ] Padding (20px) matches
- [ ] Border radius (20px) matches
- [ ] Active state (green border, enhanced shadow) matches
- [ ] Press animation (scale 0.98) matches
- [ ] Shadow soft vs soft-active matches

### Toast
- [ ] Position (top-6 left-6 right-6) matches
- [ ] Animation (slide from top, fade) matches
- [ ] Duration (500ms) matches
- [ ] Icon colors match
- [ ] Action button styling matches

### BottomSheet
- [ ] Slide up animation matches
- [ ] Backdrop opacity (40%) matches
- [ ] Top border radius (28px) matches
- [ ] Drag handle matches
- [ ] Header styling matches
- [ ] Content padding matches

### Header
- [ ] Icon positioning matches
- [ ] Title/subtitle styling matches
- [ ] Min height (44px) matches

### Badge
- [ ] All status colors match
- [ ] Text size (10px) matches
- [ ] Padding matches
- [ ] Uppercase text matches

### Switch
- [ ] Size (48x28) matches
- [ ] Animation duration (200ms) matches
- [ ] Thumb size (24px) matches
- [ ] Colors match

### SegmentedControl
- [ ] Background color matches
- [ ] Selected state (white bg, shadow) matches
- [ ] Animation matches
- [ ] Padding matches

## 📱 Screens

### OnboardingWelcomeScreen
- [ ] Background blobs match
- [ ] Icon container (128x128) matches
- [ ] Slide animation matches
- [ ] Indicators match
- [ ] Button styling matches

### LoginScreen
- [ ] Logo gradient matches
- [ ] Form spacing matches
- [ ] Context selection view matches
- [ ] Forgot password flow matches
- [ ] OTP input styling matches

### HomeScreen
- [ ] Avatar size (48x48) matches
- [ ] Status chips match
- [ ] Summary card matches
- [ ] Quick action cards match
- [ ] Grid layout matches

### PayrollScreen
- [ ] Tab control matches
- [ ] Payslip cards match
- [ ] Medical limit card matches
- [ ] Claim forms match
- [ ] Loan form matches

### TimeHRScreen
- [ ] Clock card matches
- [ ] Week navigation matches
- [ ] Timesheet entries match
- [ ] Leave form matches
- [ ] Visit form matches
- [ ] Biometric camera overlay matches

### ProfileScreen
- [ ] Profile menu matches
- [ ] Personal details view matches
- [ ] Family view matches
- [ ] Documents view matches
- [ ] Bank accounts view matches
- [ ] Tax configuration matches
- [ ] Security settings match
- [ ] Gemini chat matches

### ApprovalsScreen
- [ ] Request cards match
- [ ] Filter tabs match
- [ ] Approve/reject buttons match

## 🎬 Animations

- [ ] Screen transitions (200ms) match
- [ ] Onboarding slide transitions (300ms) match
- [ ] Toast animations (500ms) match
- [ ] BottomSheet slide (400ms) match
- [ ] Button press animations match
- [ ] Card press animations match

## 📐 Layout

- [ ] Max width (400px / max-w-md) matches
- [ ] Container centering matches
- [ ] Bottom navigation positioning matches
- [ ] Floating action button positioning matches
- [ ] Padding/margins match exactly

## 🎨 Visual Details

- [ ] All shadows match opacity and blur
- [ ] All border colors match
- [ ] All background colors match
- [ ] All text colors match
- [ ] Icon sizes match
- [ ] Image aspect ratios match

## 🔧 Functionality

- [ ] Navigation flow matches
- [ ] State management matches
- [ ] Form validation matches
- [ ] Error handling matches
- [ ] Loading states match
- [ ] Toast messages match

## 📦 Build & Deploy

- [ ] APK builds successfully
- [ ] App runs on Android device
- [ ] No runtime errors
- [ ] Performance is acceptable
- [ ] All features work as expected

---

**Note**: Check each item systematically by comparing side-by-side with the React version at https://ess-animation-16414844882.us-west1.run.app/

