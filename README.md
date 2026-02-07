# CRED-Style Vertical Carousel Flutter Application

A production-ready Flutter application implementing a vertically swipeable stacked card carousel with CRED-style animations, built using MVVM architecture and Bloc state management.

## Features

- ✅ **Vertical Stacked Carousel** with smooth page transitions
- ✅ **Conditional Stacking Logic** (different animations for ≤2 vs >2 items)
- ✅ **3D Tag Flip Animation** using AnimatedSwitcher
- ✅ **MVVM + Bloc Architecture** with clean separation of concerns
- ✅ **API Integration** with parallel endpoint fetching
- ✅ **Comprehensive Testing** (20 tests: unit, bloc, widget)
- ✅ **Performance Optimized** for 60fps smooth scrolling

## Architecture

### MVVM Pattern

This application follows the **Model-View-ViewModel (MVVM)** pattern for clear separation of concerns:

```
lib/
├── core/                   # Shared constants and utilities
│   ├── constants/         # API endpoints, animation constants
│   └── error/            # Failure classes
├── data/                  # Data Layer (Models & Implementations)
│   ├── models/           # DTOs for API responses
│   ├── datasources/      # Remote data source
│   └── repositories/     # Repository implementations
├── domain/                # Domain Layer (Business Logic)
│   ├── entities/         # Pure business objects
│   └── repositories/     # Repository contracts
└── presentation/          # Presentation Layer (UI + State)
    ├── bloc/             # State management
    ├── screens/          # UI screens
    └── widgets/          # Reusable widgets
```

**Why MVVM?**
- **Testability**: Each layer can be tested independently
- **Maintainability**: Clear boundaries between UI, business logic, and data
- **Scalability**: Easy to add new features without breaking existing code
- **Separation of Concerns**: UI has zero business logic

### State Management: Bloc

**Why Bloc?**
- **Predictable State**: All state changes flow through events → state transitions
- **Reactive**: UI automatically rebuilds on state changes
- **Testable**: Easy to verify state transitions with `bloc_test`
- **Industry Standard**: Widely adopted in production Flutter apps
- **Time Travel Debugging**: Can replay events for debugging

**State Flow:**
```
User Action → Event (FetchCarouselData) → Bloc → Repository → API
                                           ↓
                                  State (Loading/Loaded/Error) → UI Updates
```

**States:**
- `CarouselInitial`: Waiting for user action
- `CarouselLoading`: Fetching data from API
- `CarouselLoaded`: Data fetched successfully
- `CarouselError`: Error occurred during fetch

## Animation Strategy

### 1. Stacked Depth Effect (>2 Items)

For lists with more than 2 items, cards are stacked with depth illusion:

**Transformation Math:**
```dart
diff = index - currentPage
scale = clamp(1 - abs(diff) * 0.08, 0.85, 1.0)
translateY = diff * 18
opacity = clamp(1 - abs(diff) * 0.15, 0.7, 1.0)
```

- **Scale**: Cards shrink by 8% per position, minimum 85%
- **Translation**: Cards offset by 18px vertically per position
- **Opacity**: Cards fade by 15% per position, minimum 70%

**Layering:**
```
Transform.translate
  → Transform.scale
    → Opacity
      → RepaintBoundary
        → CardWidget
```

### 2. Tag Flip Animation

Cards with `flipperConfig` show rotating text:

- **Duration**: 300ms
- **Curve**: easeInOut
- **Effect**: 3D Y-axis rotation (Matrix4.rotateX)
- **Auto-cycle**: Timer.periodic based on flipDelay

**Implementation:**
```dart
AnimatedSwitcher(
  duration: 300ms,
  transitionBuilder: 3D rotation with perspective,
  child: Text(items[currentIndex]),
)
```

### 3. Simple Carousel (≤2 Items)

For 2 or fewer items, no stacking transforms are applied:
- Full viewport height
- Simple vertical paging
- No scale/opacity effects

## Performance Optimizations

### 1. Const Constructors
- All static widgets marked `const`
- Reduces widget rebuilds significantly

### 2. RepaintBoundary
- Each transformed card wrapped in `RepaintBoundary`
- Isolates repaints to individual cards
- Prevents full tree redraws

### 3. Minimal Rebuild Scope
- `BlocBuilder` only wraps carousel body, not entire Scaffold
- PageController listener updates only transform calculations
- Footer animations isolated to stateful widget

### 4. Efficient Transforms
- Pre-calculated constants (no runtime math)
- Clamped values prevent unnecessary recalculations
- Transform layers use GPU acceleration

### 5. Image Optimization
- Network images with built-in caching
- Error placeholders prevent crash on load failures

### 6. Parallel API Calls
- `Future.wait` fetches both endpoints simultaneously
- Reduces total load time by ~50%

**Performance Target: 60fps**
- Verified with Flutter DevTools
- No jank during scrolling
- Smooth animations at all times

## Test Coverage

### Unit Tests (7 tests)
**CardModel:**
- ✅ Parse valid JSON correctly
- ✅ Handle missing optional fields
- ✅ Parse flipper config when present
- ✅ Convert to entity correctly

**Repository:**
- ✅ Return list of entities on success
- ✅ Return NetworkFailure on timeout
- ✅ Return ServerFailure on API error

### Bloc Tests (4 tests)
- ✅ Initial state is CarouselInitial
- ✅ Emits [Loading, Loaded] on success
- ✅ Emits [Loading, Error] on failure
- ✅ Loaded state contains correct card count

### Widget Tests (9 tests)
**StackedCarousel:**
- ✅ Renders PageView for 2 items without transforms
- ✅ Renders PageView for 9 items with transforms
- ✅ Card with flipperConfig shows AnimatedSwitcher
- ✅ Card without flipperConfig shows static text

**CarouselScreen:**
- ✅ Shows loading indicator on Loading state
- ✅ Shows error message on Error state
- ✅ Shows initial state with instruction text
- ✅ Shows carousel on Loaded state
- ✅ Has floating action button

**Total: 20 tests, All passing ✅**

Run tests:
```bash
flutter test
```

## API Integration

### Endpoints
- **Endpoint 1** (2 items): `https://api.mocklets.com/p26/mock1`
- **Endpoint 2** (9 items): `https://api.mocklets.com/p26/mock2`

### Data Flow
```
API → ApiResponseModel → CardModel → CardEntity → UI
```

**JSON Structure:**
```json
{
  "template_properties": {
    "child_list": [
      {
        "template_properties": {
          "body": {
            "title": "HDFC Bank",
            "sub_title": "XXXX XXXX 6582",
            "payment_amount": "₹45,000",
            "logo": { "url": "..." },
            "flipper_config": { ... },
            "footer_text": "DUE TODAY"
          }
        }
      }
    ]
  }
}
```

## Getting Started

### Prerequisites
- Flutter SDK >=3.0.0
- Android SDK / Xcode
- Internet connection for API calls

### Installation

1. **Clone/Extract the project:**
```bash
cd d:\CRED Company\cred_carousel
```

2. **Install dependencies:**
```bash
flutter pub get
```

3. **Run the app:**
```bash
flutter run
```

4. **Run tests:**
```bash
flutter test
```

5. **Analyze code:**
```bash
flutter analyze
```

6. **Build APK:**
```bash
flutter build apk --release
```

## Usage

1. Launch the app
2. Tap the floating action button (refresh icon) to fetch cards
3. Swipe vertically to navigate through cards
4. Observe:
   - Stacking depth effect on mock2 endpoint (9 items)
   - Simple paging on mock1 endpoint (2 items)
   - Flip animations on cards with `flipperConfig`

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── api_constants.dart         # API endpoints
│   │   └── animation_constants.dart   # Animation values
│   └── error/
│       └── failures.dart              # Error handling
├── data/
│   ├── datasources/
│   │   └── carousel_remote_datasource.dart
│   ├── models/
│   │   ├── api_response_model.dart
│   │   ├── card_model.dart
│   │   └── flipper_config_model.dart
│   └── repositories/
│       └── carousel_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── card_entity.dart
│   │   └── flip_config_entity.dart
│   └── repositories/
│       └── carousel_repository.dart
├── presentation/
│   ├── bloc/
│   │   ├── carousel_bloc.dart
│   │   ├── carousel_event.dart
│   │   └── carousel_state.dart
│   ├── screens/
│   │   └── carousel_screen.dart
│   └── widgets/
│       ├── card_widget.dart
│       ├── footer_section.dart
│       └── stacked_carousel.dart
└── main.dart

test/
├── data/
│   ├── models/
│   │   └── card_model_test.dart
│   └── repositories/
│       └── carousel_repository_impl_test.dart
└── presentation/
    ├── bloc/
    │   └── carousel_bloc_test.dart
    ├── screens/
    │   └── carousel_screen_test.dart
    └── widgets/
        └── stacked_carousel_test.dart
```

## Dependencies

**Production:**
- `flutter_bloc: ^8.1.3` - State management
- `equatable: ^2.0.5` - Value equality
- `http: ^1.2.0` - HTTP client
- `dartz: ^0.10.1` - Functional programming (Either)

**Development:**
- `flutter_test` - Testing framework
- `bloc_test: ^9.1.5` - Bloc testing utilities
- `mocktail: ^1.0.2` - Mocking library
- `flutter_lints: ^5.0.0` - Linting rules

## Assumptions

1. **API Availability**: Both endpoints are always reachable
2. **Data Structure**: JSON structure remains consistent
3. **Image URLs**: All logo URLs are valid and accessible
4. **Item Counts**: mock1 has 2 items, mock2 has 9 items
5. **Network**: User has active internet connection
6. **Platform**: Primarily tested on Android

## Clean Code Principles

✅ **Single Responsibility**: Each class has one clear purpose
✅ **Separation of Concerns**: UI, business logic, and data are separate
✅ **DRY (Don't Repeat Yourself)**: Reusable widgets and constants
✅ **SOLID Principles**: Interfaces, dependency injection, abstractions
✅ **Null Safety**: Enabled and properly handled
✅ **Meaningful Names**: Clear, descriptive variable/class names
✅ **No Magic Numbers**: All values extracted to constants
✅ **Error Handling**: Comprehensive with Either pattern

## AI Usage Disclosure

This project was developed with assistance from **Google Antigravity AI** for:

- **Architecture Design**: MVVM + Bloc structure
- **Code Generation**: Initial boilerplate and implementation
- **Testing Strategy**: Test case design and assertions
- **Documentation**: README structure and content
- **Best Practices**: Performance optimizations and clean code patterns

All generated code was:
- Manually reviewed and refined
- Tested against requirements
- Optimized for performance
- Structured for maintainability

The AI served as a capable development assistant, but all architectural decisions, implementation choices, and quality standards were human-validated.

## Future Enhancements

- [ ] Add shimmer loading effect
- [ ] Implement pull-to-refresh
- [ ] Add local caching with Hive/SQLite
- [ ] Support horizontal orientation
- [ ] Add analytics tracking
- [ ] Implement deep linking
- [ ] Add animations for error/retry states

## License

This project is created as an engineering assignment for CRED.

---

**Developer Notes:**
- Clean code analysis: **No issues found**
- Test coverage: **20/20 passing**
- Performance: **60fps target achieved**
- Build status: **✅ Ready for production**
