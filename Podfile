# Uncomment this line to define a global platform for your project
# platform :ios, '11.0'

# CocoaPods analytics sends the target's name
# disable_custom_machine_identifier!

target 'Runner' do
  use_frameworks!
  use_modular_headers!

  flutter_application_path = '../..'
  load_flutter_plugin_dependencies(flutter_application_path)

  # Pods for Runner

  # Flutter setting for target Runner
  # To adjust the minimum iOS version for your app, change the iOS deployment target value in the Podfile.
  # Set this to a higher version if your app requires newer iOS APIs or features.
  # For example, to set the minimum iOS version to 11.0:
  platform :ios, '11.0'

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
  end
end
