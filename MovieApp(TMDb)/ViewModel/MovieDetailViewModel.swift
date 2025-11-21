//
//  MovieDetailViewModel.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import Foundation

final class MovieDetailViewModel {

    private let movieId: Int
    var onUpdate: (() -> Void)?
    var onError: ((Error) -> Void)?

    private(set) var details: MovieDetailResponse?
    private(set) var trailerKey: String?

    init(movieId: Int) {
        self.movieId = movieId
    }

    func load() {
        fetchDetails()
        fetchTrailer()
    }
}

private extension MovieDetailViewModel {
    func fetchDetails() {
        NetworkService.shared.fetchMovieDetails(movieId: movieId) { [weak self] result in
            switch result {
            case .success(let response):
                self?.details = response
                DispatchQueue.main.async { self?.onUpdate?() }
            case .failure(let error):
                DispatchQueue.main.async { self?.onError?(error) }
            }
        }
    }

    func fetchTrailer() {
        NetworkService.shared.fetchMovieTrailers(movieId: movieId) { [weak self] result in
            switch result {
            case .success(let response):
                let youtubeTrailer = response.results.first {
                    $0.site == "YouTube" && $0.type == "Trailer"
                }
                self?.trailerKey = youtubeTrailer?.key
                DispatchQueue.main.async { self?.onUpdate?() }

            case .failure(let error):
                DispatchQueue.main.async { self?.onError?(error) }
            }
        }
    }
}
