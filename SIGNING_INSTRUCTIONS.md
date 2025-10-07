# iOS Code Signing Instructions for Nexus AI Pro

To run your Flutter iOS app on a physical device or distribute it (e.g., to TestFlight or the App Store), you need to configure code signing within Xcode.

Follow these steps:

1.  **Open the iOS project in Xcode:**
    *   Navigate to the `ios` directory of your Flutter project.
    *   Open the `Runner.xcworkspace` file (not `Runner.xcodeproj`). You can do this by double-clicking it or using the command:
        ```bash
        open Runner.xcworkspace
        ```

2.  **Select the Runner Project:**
    *   In Xcode's Project Navigator (left sidebar), select the `Runner` project at the very top.

3.  **Go to Signing & Capabilities:**
    *   In the main content area, ensure the `Runner` target is selected (next to `PROJECT` and `TARGETS`).
    *   Click on the `Signing & Capabilities` tab.

4.  **Select your Team:**
    *   Locate the `Team` dropdown menu.
    *   Select your personal team or an organizational team associated with your Apple Developer Program account. If you don't see any teams, you might need to add your Apple ID to Xcode:
        *   Go to `Xcode` > `Settings` (or `Preferences` on older Xcode versions) > `Accounts`.
        *   Click the `+` button to add your Apple ID.

5.  **Xcode will automatically manage signing:**
    *   Once a valid `Team` is selected, Xcode will attempt to automatically manage the signing certificate and provisioning profile. You should see "Xcode Managed Profile" appear.
    *   Ensure the `Bundle Identifier` matches the one specified in your `pubspec.yaml` (e.g., `com.example.nexus_ai_pro`). Xcode usually sets this correctly based on your Flutter project.

6.  **Connect a device and run:**
    *   Connect your iOS device to your Mac.
    *   Select your device from the scheme dropdown menu (next to the play/stop buttons).
    *   Click the "Run" button (the play icon) to build and install the app on your device.

**Troubleshooting Tips:**

*   **"Failed to create provisioning profile"**: Ensure your Apple Developer account is active and you have selected a valid team. You might need to clean the build folder (`Product` > `Clean Build Folder`) or revoke existing certificates/profiles if there are conflicts in your developer portal.
*   **"No profiles for..."**: If automatic signing fails, try unchecking and re-checking "Automatically manage signing," or manually create a provisioning profile in your Apple Developer account and import it.
*   **Trusting Developer:** On your iOS device, after installing for the first time, you might need to trust your developer certificate: Go to `Settings` > `General` > `VPN & Device Management` (or `Device Management` on older iOS versions) and trust your developer app.
