//
//  StoryCell.swift
//  M2Homework10
//
//  Created by Oleg Konstantinov on 30.11.2025.
//

import UIKit

class StoryCell: UICollectionViewCell {
    
    static var reusableIdentifier = "StoryCell"
    
    private lazy var cellImageView: UIImageView = {
        $0.frame = CGRect(x: 0, y: 0, width: bounds.width, height: 80)
        $0.layer.cornerRadius = 40
        $0.clipsToBounds = true
        $0.contentMode = .scaleAspectFill
        return $0
    }(UIImageView())
    
    private lazy var nameLabel: UILabel = {
        $0.textColor = .black
        $0.textAlignment = .center
        $0.frame = CGRect(x: 0, y: cellImageView.frame.maxY + 2, width: bounds.width, height: 20)
        return $0
    }(UILabel())
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(cellImageView)
        contentView.addSubview(nameLabel)
    }
    
    func setupCell(item: CollectionItem) {
        cellImageView.image = UIImage(named: item.image)
        nameLabel.text = item.name
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
