//
//  MessageCell.swift
//  M2Homework10
//
//  Created by Oleg Konstantinov on 30.11.2025.
//

import UIKit

class MessageCell: UICollectionViewCell {
    
    static var reusableIdentifier = "MessageCell"
    
    private lazy var cellImage: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.heightAnchor.constraint(equalToConstant: 61).isActive = true
        $0.widthAnchor.constraint(equalToConstant: 61).isActive = true
        $0.layer.cornerRadius = 20
        $0.clipsToBounds = true
        $0.contentMode = .scaleAspectFill
        return $0
    }(UIImageView())
    
    private lazy var cellLabel: UILabel = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.numberOfLines = 0
        $0.textAlignment = .left
        return $0
    }(UILabel())
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 15
        contentView.backgroundColor = .bgLightGray
        contentView.addSubview(cellImage)
        contentView.addSubview(cellLabel)
        
        setupConstraints()
    }
    
    func setupCell(item: CollectionItem) {
        cellImage.image = UIImage(named: item.image)
        cellLabel.text = item.text
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            cellImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            cellImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 13),
            cellImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            
            cellLabel.leadingAnchor.constraint(equalTo: cellImage.trailingAnchor, constant: 12),
            cellLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            cellLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 13)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
