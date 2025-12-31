# Onboarding Flow

A multi-step onboarding experience for first-time users of the Almonds App.

## 📱 Flow Structure

The onboarding consists of **6 screens** in the following order:

1. **Welcome Screen** - Introduction to the app
2. **Feature Showcase 1** - Scan Any Product
3. **Feature Showcase 2** - Track Your Health  
4. **Feature Showcase 3** - Make Better Choices
5. **Create Account Screen** - User registration
6. **Paywall Screen** - Premium subscription options

## 🎨 Wireframes

### 1. Welcome Screen
```
┌─────────────────────────────────┐
│                                 │
│         [APP LOGO/ICON]         │
│           (Large)               │
│                                 │
│         Almonds App             │
│      (Large Bold Title)         │
│                                 │
│   Your Personal Health Guide    │
│      (Subtitle/Tagline)         │
│                                 │
│   Scan. Learn. Live Healthier.  │
│        (Description)            │
│                                 │
│    [Get Started Button]         │
│         (Primary)               │
└─────────────────────────────────┘
```

### 2-4. Feature Showcase Screens
```
┌─────────────────────────────────┐
│            [Skip] →             │
│                                 │
│         [FEATURE ICON]          │
│        (Large, Colored)         │
│                                 │
│       Feature Title             │
│      (Large Bold Text)          │
│                                 │
│   Detailed description of the   │
│   feature explaining benefits   │
│        (Body Text)              │
│                                 │
│    [Continue Button]            │
│                                 │
│      ● ● ○ (Indicators)         │
└─────────────────────────────────┘
```

### 5. Create Account Screen
```
┌─────────────────────────────────┐
│      Create Your Account        │
│       (Large Bold Title)        │
│                                 │
│   Join thousands of users       │
│                                 │
│  ┌───────────────────────────┐  │
│  │ Name [Text Input]         │  │
│  └───────────────────────────┘  │
│  ┌───────────────────────────┐  │
│  │ Email [Text Input]        │  │
│  └───────────────────────────┘  │
│  ┌───────────────────────────┐  │
│  │ Password [Text Input]     │  │
│  └───────────────────────────┘  │
│                                 │
│  [✓] I agree to Terms & Privacy │
│                                 │
│    [Create Account Button]      │
│                                 │
│   Already have an account?      │
│         [Sign In]               │
└─────────────────────────────────┘
```

### 6. Paywall Screen
```
┌─────────────────────────────────┐
│      Unlock Full Access         │
│                                 │
│  ┌───────────────────────────┐  │
│  │ ✓ Unlimited Scans         │  │
│  │ ✓ Detailed Nutrition      │  │
│  │ ✓ Health Insights         │  │
│  │ ✓ History Tracking        │  │
│  │ ✓ Personalized Tips       │  │
│  │ ✓ Ad-Free Experience      │  │
│  └───────────────────────────┘  │
│                                 │
│  ┌─────────────────────────┐    │
│  │ ● MONTHLY - $9.99/mo    │    │
│  └─────────────────────────┘    │
│  ┌─────────────────────────┐    │
│  │ ○ YEARLY - $79.99/yr    │    │
│  │   Save 33%              │    │
│  └─────────────────────────┘    │
│                                 │
│    [Start 7-Day Free Trial]     │
│                                 │
│   [Continue with Free]          │
└─────────────────────────────────┘
```

## 🔧 Implementation Details

### File Structure
```
lib/features/onboarding/
├── presentation/
│   └── screens/
│       ├── onboarding_flow.dart          # Main controller
│       ├── welcome_screen.dart           # Screen 1
│       ├── feature_showcase_screen.dart  # Screens 2-4 (reusable)
│       ├── create_account_screen.dart    # Screen 5
│       └── paywall_screen.dart           # Screen 6
└── README.md
```

### Key Features

#### Navigation
- **PageView** with smooth transitions
- **Skip button** on feature showcase screens (jumps to create account)
- **Page indicators** for feature showcase screens
- **Automatic progression** through button taps

#### Persistence
- Uses `shared_preferences` to track if user has seen onboarding
- Key: `has_seen_onboarding`
- Checked on app launch in `main.dart`

#### Form Validation
- **Create Account Screen** includes:
  - Name validation (required)
  - Email validation (required, format check)
  - Password validation (required, min 6 characters)
  - Terms & conditions checkbox (must be checked to proceed)

#### Pricing Options
- **Monthly**: $9.99/month
- **Yearly**: $79.99/year (saves 33%)
- **7-day free trial** for premium
- **Free version** option available

## 🎯 User Flow

```
App Launch
    ↓
Check if first time
    ↓
┌─────────────────┐
│ First Time?     │
├─────────────────┤
│ YES → Onboarding│
│ NO  → Home      │
└─────────────────┘
    ↓
Welcome Screen
    ↓
Feature Showcase 1-3 (can skip)
    ↓
Create Account
    ↓
Paywall
    ↓
┌─────────────────────┐
│ Start Trial / Free  │
├─────────────────────┤
│ Both → Home Screen  │
│ Set onboarding seen │
└─────────────────────┘
```

## 🎨 Design System

### Colors
- **Primary**: Black (`Colors.black`)
- **Feature 1**: Blue (`Colors.blue`)
- **Feature 2**: Red (`Colors.red`)
- **Feature 3**: Amber (`Colors.amber`)
- **Premium**: Amber gradient
- **Success**: Green

### Typography
- **Font**: Nunito (via Google Fonts)
- **Title**: 32-42px, Weight 800
- **Subtitle**: 16-20px, Weight 500-600
- **Body**: 15-17px, Weight 400

### Spacing
- **Screen padding**: 30-40px
- **Element spacing**: 12-40px
- **Button height**: 56px
- **Border radius**: 12-20px

## 🔄 Integration

To integrate the onboarding flow, the `main.dart` file:

1. Checks `SharedPreferences` for `has_seen_onboarding`
2. Shows `OnboardingFlow` if false
3. Shows `HomeScreen` if true
4. Marks onboarding complete when user finishes

## 📝 TODO / Future Enhancements

- [ ] Connect to actual authentication backend
- [ ] Integrate with payment processor (Stripe/RevenueCat)
- [ ] Add analytics tracking for each screen
- [ ] Add animations between screens
- [ ] Support for social login (Google, Apple)
- [ ] A/B testing for different paywall copy
- [ ] Localization support
- [ ] Dark mode support

