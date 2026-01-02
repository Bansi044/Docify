# 🏛️ DocLense - Architecture & Design Guide

## System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        MyApp (main)                         │
│                   (Hive DB Initialized)                     │
└──────────────────────────────┬──────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│            Theme Provider (Global State)                    │
│              - Dark/Light Theme Toggle                      │
└──────────────────────────────┬──────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                  Navigation Router                          │
│            (route_page.dart - Route Management)             │
└──────────┬──────────┬──────────┬──────────┬────────────────┘
           │          │          │          │
      ┌────▼─┐    ┌───▼──┐   ┌──▼──┐   ┌──▼───┐
      │Home  │    │About │   │Sett │   │Starr │
      │Screen│    │      │   │ings │   │ed    │
      └────┬─┘    └──────┘   └─────┘   └──────┘
           │
           ▼
      ┌─────────────────────┐
      │ Image Processing    │
      │ - Camera Capture    │
      │ - Gallery Pick      │
      │ - Cropping          │
      │ - Filters           │
      └──────────┬──────────┘
                 │
                 ▼
      ┌──────────────────────┐
      │  PDF Conversion      │
      │ - Image to PDF       │
      │ - Batch Processing   │
      │ - File Naming        │
      └──────────┬───────────┘
                 │
                 ▼
      ┌──────────────────────┐
      │   Hive Database      │
      │ - 'pdfs' Box         │
      │ - 'starred' Box      │
      │ - 'preferences' Box  │
      └──────────────────────┘
```

---

## 📊 Data Flow

### Scanning & PDF Creation Flow
```
User Opens App
      ↓
Load Preferences (Hive)
      ↓
Load Theme
      ↓
Display Home Screen
      ↓
User Taps Camera
      ↓
Request Camera Permission
      ↓
Capture Image
      ↓
Display Crop Dialog
      ↓
Apply Filters (Optional)
      ↓
Convert to PDF
      ↓
Save to Hive Database
      ↓
Display Success
      ↓
Show in Grid
```

### Theme Switching Flow
```
User Opens Settings
      ↓
Toggle Dark Mode
      ↓
Update Theme Provider
      ↓
Consumer Rebuilds UI
      ↓
Save Preference to Hive
      ↓
Theme Applied Immediately
```

---

## 🔄 State Management (Provider Pattern)

### Theme Provider Structure
```dart
class DarkThemeProvider extends ChangeNotifier {
  bool _darkTheme = false;
  
  bool get darkTheme => _darkTheme;
  
  void setDarkTheme(bool value) {
    _darkTheme = value;
    notifyListeners();  // Notify consumers to rebuild
  }
}
```

### Usage in Widget
```dart
Consumer<DarkThemeProvider>(
  builder: (context, themeProvider, child) {
    return MaterialApp(
      theme: themeProvider.darkTheme ? darkTheme : lightTheme,
    );
  },
)
```

---

## 💾 Database Schema

### Hive Box: 'preferences'
```dart
[
  UserPreferences(
    firstTime: true,      // First launch flag
    darkTheme: false      // Theme preference
  )
]
```

### Hive Box: 'pdfs'
```dart
[
  [
    {
      'path': '/documents/scan_1.pdf',
      'name': 'Document 1',
      'date': '2025-12-30',
      'size': 2048000  // bytes
    },
    {
      'path': '/documents/scan_2.pdf',
      'name': 'Document 2',
      'date': '2025-12-30',
      'size': 1536000
    }
  ]
]
```

### Hive Box: 'starred'
```dart
[
  ['scan_1', 'scan_2']  // IDs of starred documents
]
```

---

## 🎨 UI Component Hierarchy

```
App
├── MyApp (StatefulWidget)
│   └── Wiredash (Analytics Wrapper)
│       └── MaterialApp
│           ├── Home Screen
│           │   ├── AppBar
│           │   ├── MainDrawer
│           │   ├── GridView (PDFs)
│           │   │   └── GridItem (Reusable)
│           │   ├── FAB (Scan Button)
│           │   └── BottomNavBar (Optional)
│           │
│           ├── Settings Screen
│           │   ├── Theme Toggle
│           │   ├── Storage Info
│           │   └── Contact Developers
│           │
│           ├── Starred Screen
│           │   └── GridView (Starred PDFs)
│           │
│           ├── About Screen
│           │   ├── App Info
│           │   ├── Version
│           │   └── Links
│           │
│           ├── PDF Preview Screen
│           │   ├── PDF Viewer
│           │   └── Action Buttons
│           │
│           ├── Image View (Fullscreen)
│           │   └── Image Display
│           │
│           ├── Multi Delete Screen
│           │   └── Batch Selection
│           │
│           └── Filter Screen
│               └── Filter Options
```

---

## 🔐 Permission Model

### Android Permissions (AndroidManifest.xml)
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.INTERNET" />
```

### Runtime Permissions (Flutter)
```dart
// Camera
await Permission.camera.request();

// Gallery
await Permission.storage.request();

// File Writing
await Permission.manageExternalStorage.request();
```

---

## 📡 Service Layer

### Route Service
- Central navigation management
- Route parameter passing
- Screen transitions

### Image Converter Service
- Image to PDF conversion
- Batch processing
- Quality optimization

### Search Service
- PDF search functionality
- Filter PDFs by name
- Recent files tracking

### Shared Preferences Service
- Simple key-value storage
- Complementary to Hive
- User settings persistence

---

## 🎯 Feature Implementation Details

### 1. Camera Scanning
**File:** `lib/screens/home.dart` (lines 100-200)
- Uses `camera` package
- Captures images
- Stores in temporary directory
- Processes to PDF

### 2. Image Cropping
**Package:** `image_cropper`
- Crop to desired dimensions
- Aspect ratio lock
- Preview before save

### 3. Filter Application
**Package:** `photofilters`
- B&W filter
- Sepia tone
- Brightness/Contrast
- Saturation
- Real-time preview

### 4. PDF Generation
**Package:** `pdf`
- Image to PDF conversion
- Multi-page support
- Custom naming
- Quality settings

### 5. File Sharing
**Package:** `share_plus`
- Share to email, messaging apps
- Native share dialog
- File size optimization

### 6. Analytics
**Package:** `wiredash`
- User feedback collection
- Crash reporting
- Feature usage tracking

---

## 🔄 Initialization Sequence

```
main()
│
├─ WidgetsFlutterBinding.ensureInitialized()
│
├─ getApplicationDocumentsDirectory()
│
├─ Hive.init(directory)
│
├─ Hive.openBox('pdfs')
├─ Hive.openBox('starred')
├─ Hive.openBox('preferences')
│
├─ Load UserPreferences (or create default)
│
├─ Initialize PDF box (if empty)
├─ Initialize starred box (if empty)
│
└─ runApp(MyApp())
    │
    └─ ChangeNotifierProvider<ThemeProvider>
        │
        └─ MaterialApp
            └─ Display IntoScreen or HomeScreen
```

---

## 📱 Responsive Design Strategy

### Device Breakpoints
```dart
class AppDimensions {
  static late double width;
  static late double height;
  
  static void init() {
    final size = MediaQuery.of(context).size;
    width = size.width;
    height = size.height;
  }
  
  // Grid columns based on device
  static int get gridCols => width > 600 ? 3 : 2;
}
```

### Tablet Detection
```dart
bool isTablet = MediaQuery.of(context).size.shortestSide > 600;

if (isTablet) {
  // Tablet layout (3 columns)
} else {
  // Phone layout (2 columns)
}
```

---

## 🎨 Theme System

### Theme Constants
**File:** `lib/constants/theme_constants.dart`

```dart
final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Color(0xFF3366FF),
  scaffoldBackgroundColor: Colors.white,
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Color(0xFF3366FF),
  scaffoldBackgroundColor: Color(0xFF121212),
);
```

### Theme Application
```dart
MaterialApp(
  theme: themeProvider.darkTheme ? darkTheme : lightTheme,
)
```

---

## 🔌 Extension Points

### Add New Screen
1. Create file: `lib/screens/new_screen.dart`
2. Extend `StatefulWidget`
3. Add route in `route_page.dart`
4. Add route constant in `route_constants.dart`
5. Reference in navigation

### Add New Model
1. Create file: `lib/models/new_model.dart`
2. Use Hive `@HiveType()` if storing
3. Generate: `flutter pub run build_runner build`

### Add New Provider
1. Extend `ChangeNotifier`
2. Add getter/setter methods
3. Call `notifyListeners()` on change
4. Wrap app with `ChangeNotifierProvider`

### Add New Service
1. Create file: `lib/services/new_service.dart`
2. Implement service methods
3. Import and use in screens

---

## 🧪 Testing Strategy

### Unit Tests
- Service logic
- Utility functions
- State management

### Widget Tests
- UI component rendering
- User interactions
- Navigation

### Integration Tests
- Full user workflows
- Database operations
- File operations

---

## 🚀 Performance Optimization

### Memory Management
- Image compression before storage
- Lazy load PDFs in grid
- Dispose resources in `dispose()`

### Build Speed
- Use `--split-per-abi` for APK
- Separate debug and release builds
- Modularize code

### Runtime Performance
- Efficient grid rendering with `ListView.builder`
- Cache images in memory
- Minimize Hive queries

---

## 🔒 Security Considerations

1. **Permissions** - Request at runtime
2. **Storage** - Use app-specific directory
3. **Data** - Encrypt sensitive preferences
4. **API Keys** - Use environment variables (lib/env.dart)
5. **File Access** - Validate paths before access

---

## 📊 Metrics & Monitoring

### Key Metrics
- App startup time
- PDF generation speed
- Memory usage
- Storage consumption
- User retention

### Tracking (Wiredash)
- Feature usage
- Crash reports
- User feedback
- Performance metrics

---

**Last Updated:** December 30, 2025
