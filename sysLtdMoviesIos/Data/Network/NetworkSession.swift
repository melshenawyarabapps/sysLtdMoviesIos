
import Foundation
import Combine

protocol NetworkSessionProtocol {
    func dataTaskPublisher(for url: URL) -> AnyPublisher<(data: Data, response: URLResponse), URLError>
}

extension URLSession: NetworkSessionProtocol {
    func dataTaskPublisher(for url: URL) -> AnyPublisher<(data: Data, response: URLResponse), URLError> {
        dataTaskPublisher(for: URLRequest(url: url))
            .eraseToAnyPublisher()
    }
}
