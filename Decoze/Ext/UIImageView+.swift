//
//  UIImageView+.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit
import Kingfisher

extension UIImageView {
    
    func downloadImage(from url: String) {
        guard let url = URL(string: url) else { return }
        self.kf.setImage(with: url, placeholder: UIImage.remove)
    }
    
}
