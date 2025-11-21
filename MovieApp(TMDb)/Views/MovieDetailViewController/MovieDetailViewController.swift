//
//  MovieDetailViewController.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import UIKit
import WebKit

class MovieDetailViewController: UIViewController {
    
    private let viewModel: MovieDetailViewModel
    private let scrollView = UIScrollView()
    private let contentView = UIStackView()
    private let posterImageView = UIImageView()
    private let titleLabel = UILabel()
    private let taglineLabel = UILabel()
    private let genreLabel = UILabel()
    private let runtimeLabel = UILabel()
    private let ratingLabel = UILabel()
    private let overviewLabel = UILabel()
    
    private var playerView: WKWebView = WKWebView()
    
    init(movieId: Int) {
        self.viewModel = MovieDetailViewModel(movieId: movieId)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        viewModel.load()
    }
}

private extension MovieDetailViewController {
    
    func bindViewModel() {
        viewModel.onUpdate = { [weak self] in
            self?.updateUI()
        }
        viewModel.onError = { error in
            print("Error:", error.localizedDescription)
        }
    }
    
    func setupUI() {
        view.backgroundColor = .systemBackground
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.axis = .vertical
        contentView.spacing = 12
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        posterImageView.contentMode = .scaleAspectFill
        posterImageView.clipsToBounds = true
        posterImageView.heightAnchor.constraint(equalToConstant: 350).isActive = true
        
        titleLabel.font = .boldSystemFont(ofSize: 24)
        taglineLabel.font = .italicSystemFont(ofSize: 16)
        taglineLabel.textColor = .gray
        genreLabel.font = .systemFont(ofSize: 16)
        runtimeLabel.font = .systemFont(ofSize: 16)
        ratingLabel.font = .boldSystemFont(ofSize: 16)
        overviewLabel.numberOfLines = 0
        overviewLabel.font = .systemFont(ofSize: 17)
        
        contentView.addArrangedSubview(posterImageView)
        contentView.addArrangedSubview(playerView)
        
        contentView.addArrangedSubview(padded(titleLabel))
        contentView.addArrangedSubview(padded(taglineLabel))
        contentView.addArrangedSubview(padded(genreLabel))
        contentView.addArrangedSubview(padded(runtimeLabel))
        contentView.addArrangedSubview(padded(ratingLabel))
        contentView.addArrangedSubview(padded(overviewLabel))
        playerView.heightAnchor.constraint(equalToConstant: 220).isActive = true
    }
    
    func updateUI() {
        guard let d = viewModel.details else { return }
        
        if let url = d.posterURL {
            posterImageView.loadImage(url: url)
        }
        
        titleLabel.text = d.title
        taglineLabel.text = d.tagline ?? ""
        genreLabel.text = "Genres: " + d.genres.map { $0.name }.joined(separator: ", ")
        runtimeLabel.text = "Duration: \(d.runtime ?? 0) min"
        ratingLabel.text = "Rating: ⭐ \(d.voteAverage)"
        overviewLabel.text = d.overview
        
        loadTrailer()
    }
    
    func loadTrailer() {
        guard let key = viewModel.trailerKey else { return }
        let url = EndPoints.youtubeTrailerURL(for: key)
        playerView.load(URLRequest(url: url))
    }
    
    func padded(_ view: UIView, inset: CGFloat = 15) -> UIStackView {
        let container = UIStackView(arrangedSubviews: [view])
        container.axis = .horizontal
        container.isLayoutMarginsRelativeArrangement = true
        container.layoutMargins = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        return container
    }
}
