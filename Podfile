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
