

import Foundation

struct Video: Identifiable, Equatable {
    let id: String
    let key: String
    let name: String
    let site: String
    let type: String

    var isYouTubeTrailer: Bool {
        site == "YouTube" && type == "Trailer"
    }

    var youtubeURL: URL? {
        guard isYouTubeTrailer else { return nil }
        return YouTubeURL.watchURL(videoKey: key)
    }
}
