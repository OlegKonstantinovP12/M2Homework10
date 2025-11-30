//
//  BannerCell.swift
//  M2Homework10
//
//  Created by Oleg Konstantinov on 30.11.2025.
//

import UIKit

class BannerCell: UICollectionViewCell {
    
    static var reusableIdentifier = "BannerCell"
    
    private lazy var cellImageView: UIImageView = {
        $0.frame = CGRect(x: 0, y: 0, width: contentView.bounds.width, height: contentView.bounds.height)
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.layer.cornerRadius = 20
        
        return $0
    }(UIImageView())
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(cellImageView)
    }
    
    func setupCell(item: CollectionItem) {
        cellImageView.image = UIImage(named: item.image)
    }
    
    private func setupConstraints() {
        
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
