# Nexus AI Pro

A deep learning AI model mobile application built with Flutter, designed to assist with STEM learning, app building, and coding tasks.

## Features

### 1. STEM Learning Assistant
*   **PDF Download Option**: Download learning materials for offline access.
*   **Difficulty Levels**: Content tailored for Beginner, Intermediate, and Advanced learners.
*   **Research Mode**: Advanced search capabilities for in-depth topic exploration.
*   **Picture Illustration**: Visual aids to enhance understanding.

### 2. Code Assistant
*   **Full Project Building**: Generate complete project structures for various languages (Go, Kotlin, React Native, Python).
*   **Download Option**: Download the generated code projects.

### 3. App Builder
*   **Mockup PNG File Generation**: Create visual mockups for app designs.
*   **Full Project Download**: Get a complete, buildable app project (APK/IPA).

## Project Structure

The project follows a clean architecture pattern, separating concerns into features, common utilities, and presentation layers.

```
nexus_ai_pro/
├── .devcontainer/           # Codespaces development container setup
├── android/                 # Android specific project files
├── ios/                     # iOS specific project files
├── lib/                     # Flutter application source code
│   ├── main.dart            # Entry point of the application
│   ├── src/                 # Core application logic
│   │   ├── app.dart         # Root widget, MaterialApp setup
│   │   ├── common/          # Reusable widgets, utilities, constants
│   │   ├── features/        # Feature-specific modules (STEM, Code, App Builder, Home)
│   │   └── routes/          # Application routing definitions
│   └── theme/               # Application theme definition
├── pubspec.yaml             # Project dependencies and metadata
└── ... (other standard Flutter files)
```

## Getting Started

### Prerequisites

*   Flutter SDK installed (version 3.10.0 or higher recommended)
*   Android Studio / Xcode for platform-specific setup
*   VS Code (recommended) or your preferred IDE

### Setup

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/your-username/nexus_ai_pro.git
    cd nexus_ai_pro
    ```

2.  **Get dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the app**:
    ```bash
    flutter run
    ```

### Development Environment (Codespaces)

If using GitHub Codespaces, the `.devcontainer` folder provides a pre-configured environment for Flutter development. Simply open the repository in a Codespace.

## App Signing

### Android

To build a release APK or AAB, you need to sign your app. Follow these steps:

1.  **Generate a keystore**: If you don't have one, create a new keystore using `keytool`:
    ```bash
    keytool -genkey -v -keystore ~/.android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
    ```
    (Replace `upload-keystore.jks` and `upload` with your preferred names.)

2.  **Create `keystore.properties`**: In the `android` directory, create a file named `key.properties` (or `keystore.properties` as in this example's reference) and add your keystore details:
    ```properties
    storePassword=<your_store_password>
    keyPassword=<your_key_password>
    keyAlias=<your_key_alias>
    storeFile=<path_to_your_keystore_file_e.g._/home/user/.android/upload-keystore.jks>
    ```
    **Note**: Keep this file private and do NOT commit it to version control. Add `android/key.properties` (or `android/keystore.properties`) to your `.gitignore`.

3.  **Configure `build.gradle`**: The `android/app/build.gradle` file already contains placeholders for signing configurations. Ensure your `key.properties` file is correctly referenced.

4.  **Build Release**: 
    ```bash
    flutter build apk --release
    flutter build appbundle --release
    ```

### iOS

Signing iOS apps requires an Apple Developer account and Xcode.

1.  **Open in Xcode**: Open the `ios/Runner.xcworkspace` file in Xcode.

2.  **Automatic Signing**: In Xcode, navigate to `Runner` target -> `Signing & Capabilities`. Check "Automatically manage signing" and select your Development Team.

3.  **Manual Signing (Advanced)**: For more control, you can manually configure provisioning profiles and certificates.

4.  **Build Release**: 
    ```bash
    flutter build ipa --release
    ```

## Contributing

Contributions are welcome! Please feel free to open issues or submit pull requests.

## License

This project is licensed under the MIT License - see the `LICENSE` file for details (if applicable, otherwise state 'proprietary' or 'no specific license').
