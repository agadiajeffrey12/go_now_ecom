# GoNow Shop - Flutter E-Commerce App

A feature-rich mobile e-commerce application built with Flutter, implementing clean feature-based architecture, Provider state management, and GetX navigation.

---

## Setup Instructions

### Prerequisites
- Flutter SDK (3.12.0 or higher)
- Dart SDK (3.12.0 or higher)
- Android Studio / Xcode (for platform-specific setup)

### Installation

```bash
# Clone the repository

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build Commands

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# All platforms
flutter build apk --release && flutter build ios --release
```

---

## Flutter Version

- **Flutter:** 3.12.0+
- **Dart:** 3.12.0+
- **Channel:** stable

---

## Architecture & State Management

### Architecture Pattern: **Feature-Based + Clean Core**

```
lib/
├── core/                    # Shared business logic & UI primitives
│   ├── models/             # Data models (Product, CartItem, Review)
│   ├── services/           # API / data layer (ProductService)
│   ├── providers/          # State management (CartProvider)
│   ├── theme/              # Colors & ThemeData (AppColors, AppTheme)
│   ├── widgets/            # Reusable UI (CustomText, CustomInput, CustomButton)
│   ├── routes/             # Named routes & GetPages
│   └── bindings/           # Dependency injection (Get.bindings)
│
├── features/               # Feature modules
│   ├── splash/             # Splash screen with animated branding
│   ├── products/           # Product browsing & detail
│   │   ├── screens/        # ProductListScreen, ProductDetailScreen
│   │   └── widgets/        # ProductCard, ReviewCard
│   ├── cart/               # Shopping cart
│   │   ├── screens/        # CartScreen
│   │   └── widgets/        # CartItemCard
│   └── checkout/           # Checkout flow
│       └── screens/        # CheckoutScreen
│
└── main.dart               # App entry point
```

### State Management: **Provider**

- **CartProvider** (`ChangeNotifier`) — manages cart state with local persistence via `shared_preferences`
- **Consumer widgets** used in UI to reactively rebuild on state changes
- Chosen for its simplicity, official Google support, and zero boilerplate compared to Bloc/Riverpod for this scale

### Navigation: **GetX (`GetMaterialApp`)**

- Declarative named routes in `app_pages.dart`
- `Get.to()`, `Get.back()`, `Get.snackbar()`, `Get.defaultDialog()` for imperative navigation
- Bindings for lazy dependency injection (`Get.lazyPut`)

---

## Key Features

| Feature | Implementation |
|---------|---------------|
| Product Listing | Grid view with cached network images |
| Search | Real-time name-based filtering |
| Product Details | Image carousel, ratings, quantity selector, reviews |
| Shopping Cart | Quantity +/-, remove items, local persistence |
| Checkout | Shipping form, payment selection, order confirmation |
| Splash Screen | Animated branding with auto-navigation |
| Sorting | Name A-Z/Z-A, Price Low/High, Rating |
| Category Filter | Horizontal scrollable ChoiceChips |
| Reviews | View & submit reviews with star ratings |
| Currency | Nigerian Naira (₦) with thousand separators |

## Packages Used

| Package | Purpose |
|---------|---------|
| `provider` | State management |
| `get` | Navigation & dependency injection |
| `google_fonts` | Sora font family |
| `cached_network_image` | Image caching |
| `shared_preferences` | Cart persistence |
| `shimmer` | Loading placeholders |

---

## Assumptions & Trade-offs

1. **Mock data via local JSON** — Chosen over a mocked API because it requires no backend, keeps the app fully offline-capable for demo purposes, and simulates loading via `Future.delayed` in `ProductService`.

2. **Provider over Riverpod** — Provider was selected because it is lighter weight, has a gentler learning curve, and is sufficient for this app's state needs without the extra ceremony of Riverpod providers.

3. **Quantity selection on detail page** — The assessment does not explicitly require quantity selection before adding to cart, but this was added as a UX improvement so users can add multiple units in one tap.

4. **Checkout as UI-only** — No real payment gateway. Order placement clears the cart and shows a success dialog. In production, this would integrate Paystack/Flutterwave for Nigerian payments.

5. **Reviews as in-memory only** — Reviews are stored in the widget state and reset on app restart. A production app would persist these to a backend.

6. **No unit tests** — Time was prioritized on features over tests. The existing `widget_test.dart` is stubbed for the default counter app.

---

## Additional Improvements with More Time

- **Real backend integration** — Replace local JSON with REST/GraphQL API
- **Payment gateway** — Integrate Paystack or Flutterwave
- **User authentication** — Login/signup with Firebase or custom backend
- **Order history** — Persist and display past orders
- **Push notifications** — Notify users of order status / promotions
- **Wishlist / Favorites** — Save products for later
- **Address book** — Multiple shipping addresses per user
- **Pagination / Infinite scroll** — Load products in batches as user scrolls
- **Widget & Unit tests** — Cover `ProductCard`, `CartProvider`, `ProductService`
- **CI/CD** — GitHub Actions for auto-testing and deployment
- **Dark mode** — Toggle between light and dark themes

---

## Evaluation Criteria Coverage

- ✅ **Code quality & structure** — Feature-based clean architecture with separation of concerns
- ✅ **State management** — Provider with ChangeNotifier, reactive UI via Consumer
- ✅ **UI implementation** — Custom reusable widgets, shimmer loaders, carousel, rating stars, Sora font
- ✅ **Error handling** — Try/catch in ProductService, error widgets for failed image loads, retry buttons
- ✅ **Reusability & maintainability** — CustomText, CustomInput, CustomButton, ReviewCard, ProductCard
- ✅ **Overall UX** — Splash screen, smooth navigation, quantity selector, category chips, sort modal, loading shimmer, snackbar feedback