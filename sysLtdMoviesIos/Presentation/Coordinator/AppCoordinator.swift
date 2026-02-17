
import Foundation
import Combine

protocol AppCoordinatorProtocol: AnyObject {
    func showFlutterMoviesList()
    func handleMovieSelected(movieId: Int)
}


final class AppCoordinator: ObservableObject, AppCoordinatorProtocol {
    weak var homeViewModel: HomeViewModel?
    var flutterBridge: FlutterBridge?

    func showFlutterMoviesList() {
        flutterBridge?.presentFlutter()
    }

    func handleMovieSelected(movieId: Int) {
        homeViewModel?.handleMovieSelected(movieId: movieId)
    }
}
