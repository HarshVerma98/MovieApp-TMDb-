//
//  MovieDetailResponse.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import Foundation

struct MovieDetailResponse: Decodable {
    let id: Int
    let title: String
    let originalTitle: String?
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let genres: [Genre]
    let runtime: Int?
    let releaseDate: String?
    let voteAverage: Double
    let voteCount: Int
    let homepage: String?
    let tagline: String?
    let status: String?

    struct Genre: Decodable {
        let id: Int
        let name: String
    }

    enum CodingKeys: String, CodingKey {
        case id, title, overview, genres, runtime, homepage, tagline, status
        case originalTitle = "original_title"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
    }
}

extension MovieDetailResponse {
    var posterURL: URL? {
        posterPath != nil ? URL(string: EndPoints.imageBaseURL + posterPath!) : nil
    }
    var backdropURL: URL? {
        backdropPath != nil ? URL(string: EndPoints.imageBaseURL + backdropPath!) : nil
    }
}
