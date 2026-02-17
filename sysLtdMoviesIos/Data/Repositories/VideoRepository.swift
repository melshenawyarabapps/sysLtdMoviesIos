

import Foundation
import Combine

final class VideoRepository: VideoRepositoryProtocol {
    private let session: NetworkSessionProtocol

    init(session: NetworkSessionProtocol = URLSession.shared) {
        self.session = session
    }

    func fetchVideos(movieId: Int) -> AnyPublisher<[Video], Error> {
        guard let url = APIConstants.videosURL(movieId: movieId) else {
            return Fail(error: URLError(.badURL))
                .eraseToAnyPublisher()
        }

        return session.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: VideoResponseDTO.self, decoder: JSONDecoder())
            .map { $0.results.map { $0.toDomain() } }
            .eraseToAnyPublisher()
    }
}
