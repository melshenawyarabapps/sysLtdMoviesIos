
#if canImport(WebKit)
import SwiftUI
import WebKit

struct YouTubePlayerView: View {
    let videoKey: String

    var body: some View {
        WebViewRepresentable(videoKey: videoKey)
    }
}


enum YouTubeURL {
    static let watchBaseURL = "https://www.youtube.com/watch"

    static func watchURL(videoKey: String) -> URL? {
        var components = URLComponents(string: watchBaseURL)
        components?.queryItems = [URLQueryItem(name: "v", value: videoKey)]
        return components?.url
    }
}

#if os(iOS)
struct WebViewRepresentable: UIViewRepresentable {
    let videoKey: String

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.isScrollEnabled = true
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        guard let url = YouTubeURL.watchURL(videoKey: videoKey) else { return }
        if webView.url != url {
            webView.load(URLRequest(url: url))
        }
    }

    func makeCoordinator() -> WebViewCoordinator {
        WebViewCoordinator()
    }
}
#elseif os(macOS)
struct WebViewRepresentable: NSViewRepresentable {
    let videoKey: String

    func makeNSView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.mediaTypesRequiringUserActionForPlayback = []
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        return webView
    }

    func updateNSView(_ webView: WKWebView, context: Context) {
        guard let url = YouTubeURL.watchURL(videoKey: videoKey) else { return }
        if webView.url != url {
            webView.load(URLRequest(url: url))
        }
    }

    func makeCoordinator() -> WebViewCoordinator {
        WebViewCoordinator()
    }
}
#endif


final class WebViewCoordinator: NSObject, WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        print("WebView navigation failed: \(error.localizedDescription)")
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        print("WebView provisional navigation failed: \(error.localizedDescription)")
    }
}
#endif
