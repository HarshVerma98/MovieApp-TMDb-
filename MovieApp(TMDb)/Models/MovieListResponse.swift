//
//  MovieListResponse.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import Foundation

struct MovieListResponse: Decodable {
    let page: Int
    let results: [Movie]
    let totalPages: Int

    enum CodingKeys: String, CodingKey {
        case page
        case results
        case totalPages = "total_pages"
    }
}

struct Movie: Decodable, Equatable {
    let id: Int
    let title: String
    let originalTitle: String?
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let genreIDs: [Int]?
    let releaseDate: String?
    let voteAverage: Double
    let voteCount: Int
    let adult: Bool
    let popularity: Double
    let video: Bool

    var isFavorite: Bool = false

    enum CodingKeys: String, CodingKey {
        case id, title, overview, popularity, adult, video
        case originalTitle = "original_title"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case genreIDs = "genre_ids"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
       
    }
}

extension Movie {
    var posterURL: URL? {
        guard let p = posterPath else { return nil }
        return URL(string: EndPoints.imageBaseURL + p)
    }
}
