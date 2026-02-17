
import SwiftUI

@main
struct moviesIosApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var coordinator = AppCoordinator()

    private let container = DependencyContainer()

    var body: some Scene {
        WindowGroup {
            HomeView(
                viewModel: makeHomeViewModel(),
                container: container
            )
            .environment(\.locale, .current)
        }
    }

    private func makeHomeViewModel() -> HomeViewModel {
        #if canImport(Flutter)
        FlutterBridge.shared.configure(engine: appDelegate.flutterEngine)
        #endif

        coordinator.flutterBridge = FlutterBridge.shared

        let viewModel = HomeViewModel(coordinator: coordinator)
        coordinator.homeViewModel = viewModel
        
        FlutterBridge.shared.onMovieSelected = { [weak coordinator] movieId in
            coordinator?.handleMovieSelected(movieId: movieId)
        }

        return viewModel
    }
}
