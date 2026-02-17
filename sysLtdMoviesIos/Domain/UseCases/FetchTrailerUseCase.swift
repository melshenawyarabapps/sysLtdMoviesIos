
import Foundation
import Combine

protocol FetchTrailerUseCaseProtocol {
    func execute(movieId: Int) -> AnyPublisher<Video?, Error>
}

final class FetchTrailerUseCase: FetchTrailerUseCaseProtocol {
    private let repository: VideoRepositoryProtocol

    init(repository: VideoRepositoryProtocol) {
        self.repository = repository
    }

    func execute(movieId: Int) -> AnyPublisher<Video?, Error> {
        repository.fetchVideos(movieId: movieId)
            .map { videos in
                videos.first { $0.isYouTubeTrailer }
            }
            .eraseToAnyPublisher()
    }
}
