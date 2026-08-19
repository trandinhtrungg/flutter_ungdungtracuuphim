# 🚀 SETUP GUIDE - Cinema Pulse

## 📋 Yêu cầu hệ thống

- **Flutter**: 3.47.0 trở lên
- **Dart**: 3.0 trở lên
- **Git**: Để clone dự án
- **Android SDK** (nếu chạy trên Android)
- **Xcode** (nếu chạy trên iOS)

---

## 🔑 Bước 1: Lấy TMDB API Key

1. Truy cập https://www.themoviedb.org/settings/api
2. Đăng ký tài khoản (nếu chưa có)
3. Yêu cầu API key tại mục "API"
4. Copy API key (trông giống: `89590438da686ea55a21a04ef5da8f66`)

---

## 📥 Bước 2: Clone & Setup

### **Option A: Command Line**

```bash
# Clone dự án
git clone https://github.com/your-repo/cinema_pulse.git
cd cinema_pulse

# Cài dependencies
flutter pub get

# Clean build cache
flutter clean
flutter pub get

# Chạy app (Android)
flutter run --dart-define=TMDB_API_KEY=YOUR_API_KEY_HERE

# Hoặc iOS
flutter run -d ios --dart-define=TMDB_API_KEY=YOUR_API_KEY_HERE
```

### **Option B: VS Code**

1. Mở Command Palette: `Ctrl+Shift+P`
2. Gõ "Clone Repository"
3. Paste repo URL
4. Chọn folder lưu
5. Mở terminal tại folder
6. Chạy: `flutter pub get`

---

## 🔧 Bước 3: Cấu hình Environment

### **Cách 1: Command Line (Recommended)**

```bash
# Android
flutter run --dart-define=TMDB_API_KEY=your_key_here

# iOS
flutter run -d ios --dart-define=TMDB_API_KEY=your_key_here

# Web
flutter run -d chrome --dart-define=TMDB_API_KEY=your_key_here
```

### **Cách 2: Launch Configuration (VS Code)**

Tạo file `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Cinema Pulse - Android",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--dart-define=TMDB_API_KEY=your_api_key_here"
      ],
      "deviceId": "emulator-5554"
    },
    {
      "name": "Cinema Pulse - iOS",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": [
        "--dart-define=TMDB_API_KEY=your_api_key_here"
      ],
      "deviceId": "iPhone"
    }
  ]
}
```

---

## 🎮 Bước 4: Chạy Ứng dụng

### **Android (Emulator)**

```bash
# Mở Android Studio
# Tạo AVD (Android Virtual Device)

# Hoặc chạy từ command line
flutter emulators --launch Pixel_4_API_30

# Chạy app
flutter run --dart-define=TMDB_API_KEY=your_key_here
```

### **iOS (Simulator)**

```bash
# Mở Xcode hoặc chạy
open -a Simulator

# Chạy app
flutter run -d ios --dart-define=TMDB_API_KEY=your_key_here
```

### **Web (Chrome)**

```bash
flutter run -d chrome --dart-define=TMDB_API_KEY=your_key_here
```

### **Device Real (Android)**

```bash
# 1. Kích hoạt USB Debugging trên device
# Settings > Developer Options > USB Debugging

# 2. Cắm device qua USB
# 3. Chạy
flutter run --dart-define=TMDB_API_KEY=your_key_here
```

---

## 🔐 Bước 5: Firebase Setup (Optional)

Để sync watchlist giữa các devices:

### **Android**

1. Truy cập [Firebase Console](https://console.firebase.google.com/)
2. Tạo project mới: "Cinema Pulse"
3. Thêm Android app:
   - Package name: `com.example.cinema_pulse`
   - SHA-1: Lấy từ `keytool -exportcert -list -v -alias androiddebugkey -keystore ~/.android/debug.keystore`
4. Download `google-services.json`
5. Copy vào `android/app/`

### **iOS**

1. Thêm iOS app trong Firebase Console
2. Download `GoogleService-Info.plist`
3. Add vào Xcode project (tại `Runner/Runner/`)

### **Dart/Flutter**

```dart
// lib/main.dart
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const CinemaPulseApp());
}
```

---

## 🧪 Bước 6: Test Setup

### **Run Unit Tests**

```bash
flutter test
```

### **Run Specific Test**

```bash
flutter test test/movie_unit_test.dart
```

### **Run with Coverage**

```bash
flutter test --coverage
```

---

## 🐛 Troubleshooting

### **"flutter command not found"**
```bash
# Thêm Flutter vào PATH
export PATH="$PATH:/path/to/flutter/bin"
```

### **"TMDB API Key not configured"**
- Đảm bảo bạn chạy với `--dart-define=TMDB_API_KEY=...`
- Kiểm tra key có đúng không tại TMDB dashboard

### **"Gradle build error"**
```bash
# Clean & rebuild
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

### **"Pod install error" (iOS)**
```bash
cd ios
rm -rf Pods
rm Podfile.lock
cd ..
flutter pub get
flutter run -d ios
```

### **"Certificate error" (iOS)**
```bash
# Open Xcode & select team
open ios/Runner.xcworkspace

# Hoặc chạy
flutter run -d ios --release
```

### **App crash khi mở**
```bash
# Check logs
flutter logs

# Rebuild
flutter clean
flutter pub get
flutter run
```

### **Database error**
```bash
# Xoá app data
# Settings > Apps > Cinema Pulse > Clear Data

# Hoặc
flutter run --release
```

---

## 📱 Platform-Specific Setup

### **Android Specific**

Chỉnh sửa `android/app/build.gradle`:

```gradle
android {
    compileSdk 34  // Update to latest
    
    defaultConfig {
        minSdkVersion 21  // Minimum supported version
        targetSdkVersion 34
    }
}
```

### **iOS Specific**

Chỉnh sửa `ios/Podfile`:

```ruby
platform :ios, '12.0'  # Minimum iOS version

post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
  end
end
```

---

## 🎯 Verify Installation

Chạy lệnh này để verify setup:

```bash
flutter doctor

# Output nên hiển thị:
# ✓ Flutter (Channel stable, 3.47.0)
# ✓ Android toolchain
# ✓ Xcode (khi develop iOS)
# ✓ Chrome (khi develop web)
```

---

## 📦 Build Release

### **Android APK**

```bash
flutter build apk --dart-define=TMDB_API_KEY=your_key_here
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### **iOS IPA**

```bash
flutter build ios --dart-define=TMDB_API_KEY=your_key_here
# Sau đó archive vào Xcode
```

### **Web Build**

```bash
flutter build web --dart-define=TMDB_API_KEY=your_key_here
# Output: build/web/
```

---

## 🔄 Update Dependencies

```bash
# Check outdated packages
flutter pub outdated

# Update all
flutter pub upgrade

# Update specific package
flutter pub upgrade package_name

# Clean & reinstall
flutter clean
flutter pub get
```

---

## 📚 Additional Resources

- [Flutter Installation](https://flutter.dev/docs/get-started/install)
- [Android Studio Setup](https://flutter.dev/docs/development/tools/android-studio)
- [Xcode Setup](https://flutter.dev/docs/development/tools/xcode)
- [TMDB API Docs](https://developer.themoviedb.org/docs)
- [Firebase Setup](https://firebase.flutter.dev/docs/overview)

---

## ✅ Success Checklist

- [ ] Flutter 3.47.0+ installed
- [ ] TMDB API key obtained
- [ ] Repository cloned
- [ ] Dependencies installed (`flutter pub get`)
- [ ] Device/Emulator connected
- [ ] Environment variable set (`--dart-define=...`)
- [ ] App runs without errors
- [ ] Movie list displays from API
- [ ] Watchlist saves to database
- [ ] Theme toggle works

Khi tất cả mục trên ✅, bạn đã sẵn sàng phát triển! 🎉
