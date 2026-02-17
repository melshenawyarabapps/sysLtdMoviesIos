

import Foundation
import Combine

final class TrailerViewModel: ObservableObject {
    enum State: Equatable {
        case loading
        case noVideos
        case playing(String) // YouTube video key
        case error(String)
    }

    @Published var state: State = .loading
    @Published var showNoVideosAlert = false

    let movieId: Int
    private let fetchTrailerUseCase: FetchTrailerUseCaseProtocol
    private var cancellables = Set<AnyCancellable>()

    init(movieId: Int, fetchTrailerUseCase: FetchTrailerUseCaseProtocol) {
        self.movieId = movieId
        self.fetchTrailerUseCase = fetchTrailerUseCase
    }

    func fetchTrailer() {
        state = .loading
        fetchTrailerUseCase.execute(movieId: movieId)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.state = .error(error.localizedDescription)
                    }
                },
                receiveValue: { [weak self] video in
                    if let video = video, video.isYouTubeTrailer {
                        self?.state = .playing(video.key)
                    } else {
                        self?.state = .noVideos
                        self?.showNoVideosAlert = true
                    }
                }
            )
            .store(in: &cancellables)
    }
}
