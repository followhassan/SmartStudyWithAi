# Setup — study more (macOS)

This document lists steps to set up a Flutter development environment for the `study more` app on macOS.

Prerequisites
- Apple ID (for Xcode from App Store)
- Admin access to install packages

1) Install Homebrew (if missing)
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

2) Install basic tools
```bash
brew install git
brew install --cask temurin         # Java JDK
brew install --cask visual-studio-code   # optional editor
```

3) Install Flutter SDK (stable)
```bash
mkdir -p $HOME/development
git clone https://github.com/flutter/flutter.git -b stable $HOME/development/flutter
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
source ~/.zshrc
flutter --version
```

4) Android tooling
```bash
brew install --cask android-studio
echo 'export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"' >> ~/.zshrc
echo 'export PATH="$PATH:$ANDROID_SDK_ROOT/emulator:$ANDROID_SDK_ROOT/tools/bin:$ANDROID_SDK_ROOT/platform-tools"' >> ~/.zshrc
source ~/.zshrc
# (Open Android Studio once to finish SDK installs and create an AVD)
```

Optional CLI installs (if sdkmanager available)
```bash
sdkmanager --install "platform-tools" "platforms;android-33" "build-tools;33.0.2" "cmdline-tools;latest"
```

5) Accept Android licenses
```bash
flutter doctor --android-licenses
```

6) iOS setup (macOS)
```bash
xcode-select --install
# Install Xcode from App Store manually, open it once to complete setup
brew install cocoapods
pod setup
```

7) Verify with Flutter
```bash
flutter precache
flutter doctor -v
```

8) Run the `study more` app (example)
- If the project folder is named `study_more` in the workspace:
```bash
cd /Users/arobiloutsourcing/StudioProjects/studymora/study_more
flutter pub get
flutter run
```
- To run on iOS Simulator:
```bash
open -a Simulator
flutter run
```

Notes
- If you are on Apple Silicon, Homebrew path may be `/opt/homebrew`; adapt the PATH edits accordingly.
- Adjust Android API / build-tools versions to match your project `android/app/build.gradle`.

If you want, I can now run `flutter doctor -v` here (if Flutter is installed) or continue by creating an onboarding script. Which would you like next?
