
import Foundation
import Combine

protocol VideoRepositoryProtocol {
    func fetchVideos(movieId: Int) -> AnyPublisher<[Video], Error>
}
