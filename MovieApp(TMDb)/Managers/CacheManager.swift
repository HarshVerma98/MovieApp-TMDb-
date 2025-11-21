//
//  CacheManager.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//


import UIKit


final class CacheManager {
    static let shared = CacheManager()
    private init() {}

    private let cache = NSCache<NSString, UIImage>()

    func loadImage(url: URL?, completion: @escaping (UIImage?) -> Void) {
        guard let url = url else { completion(nil); return }
        let key = NSString(string: url.absoluteString)

        if let cached = cache.object(forKey: key) {
            completion(cached); return
        }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data, let img = UIImage(data: data) else {
                DispatchQueue.main.async { completion(nil) }
                return
            }
            self.cache.setObject(img, forKey: key)
            DispatchQueue.main.async { completion(img) }
        }.resume()
    }
}
