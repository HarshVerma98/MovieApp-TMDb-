//
//  UIImageView+Extension.swift
//  MovieApp(TMDb)
//
//  Created by Harsh Verma on 21/11/25.
//

import UIKit

extension UIImageView {
    func loadImage(url: URL) {
        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }
            DispatchQueue.main.async {
                self.image = image
            }
        }.resume()
    }
}
