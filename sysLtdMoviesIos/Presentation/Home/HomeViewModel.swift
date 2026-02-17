
import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published var navigateToTrailer = false
    @Published var selectedMovieId: Int?

    private let coordinator: AppCoordinatorProtocol

    init(coordinator: AppCoordinatorProtocol) {
        self.coordinator = coordinator
    }


    func showMoviesList() {
        coordinator.showFlutterMoviesList()
    }

    func handleMovieSelected(movieId: Int) {
        selectedMovieId = movieId
        navigateToTrailer = true
    }
}
