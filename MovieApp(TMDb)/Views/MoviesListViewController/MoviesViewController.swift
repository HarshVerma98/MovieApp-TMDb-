//
//  MoviesViewController.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import UIKit

final class MoviesViewController: UIViewController {
    private let tableView = UITableView()
    private let viewModel = MoviesViewModel()
    private let searchBar = UISearchBar()
    private var searchTimer: Timer?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Popular Movies"
        view.backgroundColor = .systemBackground
        setupUISearchBar()
        setupTableView()
        bindViewModel()
        viewModel.loadMovies()
    }
}

private extension MoviesViewController {
    func setupTableView() {
        tableView.register(MovieCell.self, forCellReuseIdentifier: MovieCell.identifier)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 160
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    func setupUISearchBar() {
        searchBar.placeholder = "Search movies..."
        searchBar.delegate = self
        navigationItem.titleView = searchBar
    }

    func bindViewModel() {
        viewModel.onUpdate = { [weak self] in
            self?.tableView.reloadData()
        }
        viewModel.onError = { error in
            print("Error loading movies:", error.localizedDescription)
        }
    }
}

extension MoviesViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(withIdentifier: MovieCell.identifier, for: indexPath) as? MovieCell else {
            return UITableViewCell()
        }

        let movie = viewModel.movie(at: indexPath.row)
        cell.configure(with: movie)
        cell.delegate = self
        return cell
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height = scrollView.frame.size.height

        if offsetY > contentHeight - height * 1.5 {
            viewModel.loadMovies()
        }
    }


    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let movie = viewModel.movie(at: indexPath.row)
        
        let vc = MovieDetailViewController(movieId: movie.id)
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension MoviesViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        searchTimer?.invalidate()

        if searchText.trimmingCharacters(in: .whitespaces).isEmpty {
            viewModel.resetToPopular()
            return
        }

        searchTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { [weak self] _ in
            self?.viewModel.search(query: searchText)
        }
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}

extension MoviesViewController: MovieCellDelegate {
    func movieCellDidTapFavorite(_ cell: MovieCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        let movie = viewModel.movie(at: indexPath.row)

        FavoritesManager.shared.toggleFavorite(id: movie.id)

        tableView.reloadRows(at: [indexPath], with: .none)
    }
}
