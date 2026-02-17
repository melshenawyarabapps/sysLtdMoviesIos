# SysLtd Movies iOS

Native iOS application that integrates with a Flutter module to display movies from TMDB API. This is the iOS component of a cross-platform solution demonstrating Flutter module integration with native applications.

## 📱 Project Description

This iOS application is part of a multi-platform solution that demonstrates:

- **Native iOS Host App**: Built with SwiftUI and Clean Architecture
- **Flutter Module Integration**: Seamlessly embeds a Flutter module for displaying movie lists
- **Native Trailer Playback**: When a user selects a movie in Flutter, the app navigates back to native iOS to display the movie trailer using YouTube player
- **Method Channel Communication**: Bidirectional communication between Flutter and native iOS using `FlutterMethodChannel`

### Features

- 🎬 **"Show List of Movies" Button**: Launches the Flutter module to display movies from TMDB
- 🎥 **Native Trailer Screen**: Displays movie trailers using YouTube player in native SwiftUI
- 🔄 **Flutter ↔ iOS Communication**: Method channel bridge for seamless data exchange
- 🏗️ **Clean Architecture**: Follows SOLID principles with proper separation of concerns
- 💉 **Dependency Injection**: Uses a custom DI container for managing dependencies
- 🌍 **Localization Ready**: Supports multiple languages via `.xcstrings` catalogs

### Architecture

```
sysLtdMoviesIos/
├── Core/
│   └── DI/                      # Dependency Injection Container
├── Data/
│   ├── DTOs/                    # Data Transfer Objects
│   ├── Network/                 # API Constants & Network Session
│   └── Repositories/            # Repository Implementations
├── Domain/
│   ├── Models/                  # Domain Entities
│   ├── Repositories/            # Repository Protocols
│   └── UseCases/                # Business Logic Use Cases
├── FlutterIntegration/
│   └── FlutterBridge.swift      # Flutter Engine & Method Channel
├── Presentation/
│   ├── Coordinator/             # App Navigation Coordinator
│   ├── Home/                    # Home Screen (SwiftUI)
│   └── Trailer/                 # Trailer Screen with YouTube Player
└── Resources/                   # Localization Files
```

## 🔗 Related Repositories

This project is part of a three-repository solution:

| Platform | Repository |
|----------|------------|
| **Flutter Module** | [sys_ltd_movies_flutter](https://github.com/melshenawyarabapps/sys_ltd_movies_flutter.git) |
| **iOS App** | [sys_ltd_movies_ios](https://github.com/melshenawyarabapps/sys_ltd_movies_ios.git) |
| **Android App** | [sys_ltd_movies_android](https://github.com/melshenawyarabapps/sys_ltd_movies_android.git) |

## 🛠️ Requirements

- **Xcode**: 16.2 or later
- **iOS Deployment Target**: iOS 15.0+
- **CocoaPods**: Latest version
- **Flutter SDK**: 3.x (for the Flutter module)
- **macOS**: Sonoma 14.0 or later

## 🚀 How to Run

### 1. Clone All Repositories

Clone all three repositories into the same parent directory:

```bash
# Create a project directory
mkdir SysLtdMovies && cd SysLtdMovies

# Clone all repos as siblings
git clone https://github.com/melshenawyarabapps/sys_ltd_movies_flutter.git
git clone https://github.com/melshenawyarabapps/sys_ltd_movies_ios.git
git clone https://github.com/melshenawyarabapps/sys_ltd_movies_android.git
```

Your directory structure should look like:
```
SysLtdMovies/
├── sys_ltd_movies_flutter/    # Flutter module
├── sys_ltd_movies_ios/        # This iOS app
└── sys_ltd_movies_android/    # Android app
```

### 2. Build the Flutter Module

```bash
cd sys_ltd_movies_flutter

# Get Flutter dependencies
flutter pub get

# Build for iOS
flutter build ios
```

### 3. Install CocoaPods Dependencies

```bash
cd ../sys_ltd_movies_ios

# Install pods
pod install
```

### 4. Open and Run in Xcode

```bash
# Open the workspace (NOT the .xcodeproj)
open sysLtdMoviesIos.xcworkspace
```

- Select your target device/simulator
- Press `⌘ + R` to build and run

## 📦 Podfile Configuration

The project uses CocoaPods to integrate the Flutter module. Here's the complete Podfile:

```ruby
# Podfile for sysLtdMoviesIos
# Integrates the Flutter module via CocoaPods

platform :ios, '15.0'

# Path to the Flutter module (sibling directory)
flutter_application_path = '../sys_ltd_movies_flutter'
load File.join(flutter_application_path, '.ios', 'Flutter', 'podhelper.rb')

target 'sysLtdMoviesIos' do
  use_frameworks!
  install_all_flutter_pods(flutter_application_path)
end

post_install do |installer|
  flutter_post_install(installer) if defined?(flutter_post_install)

  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '18.2'
      # Required for Flutter module compatibility
      config.build_settings['ENABLE_USER_SCRIPT_SANDBOXING'] = 'NO'
    end
  end
end
```

### Key Podfile Notes:

- **Flutter Module Path**: The Podfile expects the Flutter module to be in a sibling directory (`../sys_ltd_movies_flutter`)
- **iOS Platform**: Minimum iOS 15.0
- **User Script Sandboxing**: Disabled to allow Flutter build scripts to run properly
- **Dynamic Frameworks**: Uses `use_frameworks!` for Swift compatibility

## 🔧 Troubleshooting

### Sandbox Error (rsync.samba deny)

If you see sandbox errors during build, ensure:
1. `ENABLE_USER_SCRIPT_SANDBOXING` is set to `NO` in Build Settings
2. Run `pod install` after any Podfile changes

### Flutter Module Not Found

Ensure the Flutter module is built and the path in Podfile is correct:
```bash
cd ../sys_ltd_movies_flutter
flutter build ios
```

## 👨‍💻 Author

Mohamed Elshenawy



