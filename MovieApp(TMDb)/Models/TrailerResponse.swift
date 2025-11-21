//
//  TrailerResponse.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


struct TrailerResponse: Decodable {
    let id: Int
    let results: [Trailer]
}

struct Trailer: Decodable {
    let name: String
    let key: String
    let site: String
    let type: String
}
