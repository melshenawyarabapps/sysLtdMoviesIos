

import Foundation
#if canImport(Flutter)
import Flutter
#endif
#if canImport(UIKit)
import UIKit
#endif


enum FlutterChannelConstants {
    static let channelName = "com.movies.movies_flutter/channel"
    static let methodName = "onMovieTap"
    static let movieIdKey = "movieId"
}


protocol FlutterEngineProtocol: AnyObject {
    func start()
    func setMessageHandler(channel: String, handler: @escaping (String, Any?) -> Void)
}


final class FlutterBridge: ObservableObject {
    static let shared = FlutterBridge()

    var onMovieSelected: ((Int) -> Void)?

    #if canImport(Flutter)
    private(set) var flutterEngine: FlutterEngine?

    private weak var presentedFlutterVC: FlutterViewController?

    private var methodChannel: FlutterMethodChannel?

    func configure(engine: FlutterEngine) {
        self.flutterEngine = engine
        let channel = FlutterMethodChannel(
            name: FlutterChannelConstants.channelName,
            binaryMessenger: engine.binaryMessenger
        )
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handleFlutterMethodCall(method: call.method, arguments: call.arguments)
            result(nil)
        }
        self.methodChannel = channel
    }

    func presentFlutter() {
        guard let engine = flutterEngine else {
            print("[FlutterBridge] Engine not configured. Call configure(engine:) first.")
            return
        }

        let flutterVC = FlutterViewController(engine: engine, nibName: nil, bundle: nil)
        flutterVC.modalPresentationStyle = .fullScreen

        guard let rootVC = Self.topViewController() else {
            print("[FlutterBridge] No root view controller found.")
            return
        }

        rootVC.present(flutterVC, animated: true)
        presentedFlutterVC = flutterVC
    }

    func dismissFlutter(completion: (() -> Void)? = nil) {
        guard let flutterVC = presentedFlutterVC else {
            completion?()
            return
        }
        flutterVC.dismiss(animated: true) {
            completion?()
        }
        presentedFlutterVC = nil
    }

    private static func topViewController() -> UIViewController? {
        guard let windowScene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene }).first,
              let rootVC = windowScene.windows.first(where: { $0.isKeyWindow })?.rootViewController
        else { return nil }

        var top = rootVC
        while let presented = top.presentedViewController {
            top = presented
        }
        return top
    }

    #else

    func configure(engine: Any) {}
    func presentFlutter() {
        print("[FlutterBridge] Flutter SDK not available.")
    }
    func dismissFlutter(completion: (() -> Void)? = nil) {
        completion?()
    }
    #endif


    private var testEngine: FlutterEngineProtocol?

    func configure(testEngine: FlutterEngineProtocol) {
        self.testEngine = testEngine
        testEngine.start()
        testEngine.setMessageHandler(channel: FlutterChannelConstants.channelName) { [weak self] method, arguments in
            self?.handleFlutterMethodCall(method: method, arguments: arguments)
        }
    }


    private init() {}

    private func handleFlutterMethodCall(method: String, arguments: Any?) {
        guard method == FlutterChannelConstants.methodName else { return }

        let movieId: Int?

        if let args = arguments as? [String: Any],
           let id = args[FlutterChannelConstants.movieIdKey] as? Int {
            movieId = id
        } else if let args = arguments as? [String: Any],
                  let idStr = args[FlutterChannelConstants.movieIdKey] as? String,
                  let id = Int(idStr) {
            movieId = id
        } else if let id = arguments as? Int {
            movieId = id
        } else if let idStr = arguments as? String, let id = Int(idStr) {
            movieId = id
        } else {
            movieId = nil
        }

        guard let movieId = movieId else { return }

        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if self.testEngine != nil {
                self.onMovieSelected?(movieId)
                return
            }
            #if canImport(Flutter)
            self.dismissFlutter {
                self.onMovieSelected?(movieId)
            }
            #else
            self.onMovieSelected?(movieId)
            #endif
        }
    }
}
