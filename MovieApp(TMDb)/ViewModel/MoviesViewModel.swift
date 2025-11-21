//
//  Mode.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import Foundation

enum Mode {
    case popular
    case search(query: String)
}

final class MoviesViewModel {
    private var currentPage = 1
    private var totalPages = 1
    private var isLoading = false

    private(set) var movies: [Movie] = []
    var onUpdate: (() -> Void)?
    var onError: ((Error) -> Void)?
    var mode: Mode = .popular
    
    func loadMovies() {
        guard !isLoading else { return }
        guard currentPage <= totalPages else { return }

          isLoading = true

          switch mode {
          case .popular:
              NetworkService.shared.fetchPopularMovies(page: currentPage) { [weak self] result in
                  self?.handleResult(result)
              }
          case .search(let query):
              NetworkService.shared.searchMovies(query: query, page: currentPage) { [weak self] result in
                  self?.handleResult(result)
              }
          }
    }

    func search(query: String) {
        mode = .search(query: query)
        movies.removeAll()
        currentPage = 1
        totalPages = 1
        loadMovies()
    }

    func resetToPopular() {
        mode = .popular
        movies.removeAll()
        currentPage = 1
        totalPages = 1
        loadMovies()
    }
}


extension MoviesViewModel {
    var count: Int { movies.count }

    func movie(at index: Int) -> Movie {
        return movies[index]
    }
}

private extension MoviesViewModel {
    func handleResult(_ result: Result<MovieListResponse, Error>) {
        isLoading = false
        switch result {
        case .success(let response):
            currentPage = response.page + 1
            totalPages = response.totalPages
            movies.append(contentsOf: response.results)

            DispatchQueue.main.async { self.onUpdate?() }

        case .failure(let error):
            DispatchQueue.main.async { self.onError?(error) }
        }
    }
}
