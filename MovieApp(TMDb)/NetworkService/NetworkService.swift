//
//  NetworkService.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import Foundation

final class NetworkService {
    static let shared = NetworkService()
    private init() {}
    private let session = URLSession.shared

    // MARK: - Popular Movies
    func fetchPopularMovies(page: Int,
                            completion: @escaping (Result<MovieListResponse, Error>) -> Void) {

        let query = [URLQueryItem(name: "page", value: "\(page)")]

        guard let url = makeURL(path: "/movie/popular", queryItems: query) else {
            return completion(.failure(
                NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])
            ))
        }

        fetch(url: url, completion: completion)
    }
    
    // MARK: - Detail of the Movie.
    func fetchMovieDetails(movieId: Int, completion: @escaping (Result<MovieDetailResponse, Error>) -> Void) {
        guard let url = makeURL(path: "/movie/\(movieId)") else {
            completion(.failure(NSError(domain: "", code: -1,
                userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        fetch(url: url, completion: completion)
    }

    // MARK: - Fetch Trailers
    func fetchMovieTrailers(movieId: Int, completion: @escaping (Result<TrailerResponse, Error>) -> Void) {
        guard let url = makeURL(path: "/movie/\(movieId)/videos") else {
            completion(.failure(NSError(domain: "", code: -1,
                userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        fetch(url: url, completion: completion)
    }
    
    // MARK: - Searching movies
    func searchMovies(query: String, page: Int = 1, completion: @escaping (Result<MovieListResponse, Error>) -> Void) {
        let items = [
            URLQueryItem(name: "query", value: query),
            URLQueryItem(name: "page", value: "\(page)")
        ]

        guard let url = makeURL(path: "/search/movie", queryItems: items) else {
            completion(.failure(NSError(domain: "", code: -1, userInfo: nil)))
            return
        }

        fetch(url: url, completion: completion)
    }
}

// MARK: - Extension

private extension NetworkService {

    // URL Builder
    func makeURL(path: String, queryItems: [URLQueryItem] = []) -> URL? {
        var components = URLComponents(string: EndPoints.baseURL + path)

        var items = [
            URLQueryItem(name: "api_key", value: EndPoints.apiKey),
            URLQueryItem(name: "language", value: "en-US")
        ]

        items.append(contentsOf: queryItems)
        components?.queryItems = items

        return components?.url
    }
    
    // Generic Function for Fetch
    func fetch<T: Decodable>(url: URL,
                                     completion: @escaping (Result<T, Error>) -> Void) {

        session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "", code: -1,
                                            userInfo: [NSLocalizedDescriptionKey: "No data"])))
                return
            }

            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }

        }.resume()
    }
    
}
