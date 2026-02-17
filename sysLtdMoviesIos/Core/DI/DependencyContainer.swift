

import Foundation

final class DependencyContainer {

    private lazy var networkSession: NetworkSessionProtocol = URLSession.shared


    func makeVideoRepository() -> VideoRepositoryProtocol {
        VideoRepository(session: networkSession)
    }

    func makeFetchTrailerUseCase() -> FetchTrailerUseCaseProtocol {
        FetchTrailerUseCase(repository: makeVideoRepository())
    }

    func makeTrailerViewModel(movieId: Int) -> TrailerViewModel {
        TrailerViewModel(
            movieId: movieId,
            fetchTrailerUseCase: makeFetchTrailerUseCase()
        )
    }
}
