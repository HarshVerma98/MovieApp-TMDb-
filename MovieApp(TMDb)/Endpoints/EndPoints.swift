//
//  EndPoints.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import Foundation

enum EndPoints {
    static let apiKey = "d0fd9071e9afc60549dfa70893069e93"
    static let baseURL = "https://api.themoviedb.org/3"
    static let imageBaseURL = "https://image.tmdb.org/t/p/w500"
    
    static func youtubeTrailerURL(for key: String) -> URL {
        return URL(string: "https://www.youtube.com/watch?v=\(key)")!
    }
}
