

import Foundation

struct VideoResponseDTO: Decodable {
    let id: Int
    let results: [VideoDTO]
}

struct VideoDTO: Decodable {
    let id: String
    let key: String
    let name: String
    let site: String
    let type: String

    func toDomain() -> Video {
        Video(
            id: id,
            key: key,
            name: name,
            site: site,
            type: type
        )
    }
}
