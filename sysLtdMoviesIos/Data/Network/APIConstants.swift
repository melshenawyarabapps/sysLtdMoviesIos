

import Foundation

enum APIConstants {
    static let baseURL = "https://api.themoviedb.org/3"
    static let imageBaseURL = "https://image.tmdb.org/t/p/w500"
    static let youtubeWatchBaseURL = "https://www.youtube.com/watch"
    static let apiKey = "2a81b0f3fbbe3656bd9be040bdeed583"

    static func videosURL(movieId: Int) -> URL? {
        var components = URLComponents(string: "\(baseURL)/movie/\(movieId)/videos")
        components?.queryItems = [
            URLQueryItem(name: "api_key", value: apiKey)
        ]
        return components?.url
    }
}
