
import UIKit
#if canImport(Flutter)
import Flutter
#endif
#if canImport(FlutterPluginRegistrant)
import FlutterPluginRegistrant
#endif

#if canImport(Flutter)
@Observable
class AppDelegate: FlutterAppDelegate {
    let flutterEngine = FlutterEngine(name: "movies_flutter_engine")

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        flutterEngine.run()
        GeneratedPluginRegistrant.register(with: flutterEngine)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
#else
@Observable
class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        return true
    }
}
#endif
