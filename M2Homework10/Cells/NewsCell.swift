//
//  NewsCell.swift
//  M2Homework10
//
//  Created by Oleg Konstantinov on 30.11.2025.
//

import UIKit

class NewsCell: UICollectionViewCell {
    
    static var reusableIdentifier = "NewsCell"
    
    private lazy var titleLabel = setupLabel(size: 24, weight: .bold)
    private lazy var overviewLabel = setupLabel(size: 14, lines: 0, weight: .medium)
    
    private lazy var cellImage: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.layer.cornerRadius = 15
        
        return $0
    }(UIImageView())
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        contentView.addSubview(cellImage)
        contentView.addSubview(titleLabel)
        contentView.addSubview(overviewLabel)
        
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupCell(item: CollectionItem) {
        cellImage.image = UIImage(named: item.image)
        titleLabel.text = item.header
        overviewLabel.text = item.text
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            cellImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cellImage.topAnchor.constraint(equalTo: contentView.topAnchor),
            cellImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cellImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 25),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            
            overviewLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            overviewLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            overviewLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 41)
            
        ])
    }
    
    private func setupLabel(size: CGFloat, lines: Int = 1, weight: UIFont.Weight) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: size, weight: weight)
        label.textAlignment = .left
        label.textColor = .white
        label.numberOfLines = lines
        return label
    }
}
