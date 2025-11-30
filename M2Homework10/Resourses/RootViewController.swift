//
//  ViewController.swift
//  M2Homework10
//
//  Created by Oleg Konstantinov on 30.11.2025.
//

import UIKit

class RootViewController: UIViewController {
    
    private var collectionData = CollectionSection.mockData()
    
    private lazy var collectionView: UICollectionView = {
        $0.register(StoryCell.self, forCellWithReuseIdentifier: StoryCell.reusableIdentifier)
        $0.register(MessageCell.self, forCellWithReuseIdentifier: MessageCell.reusableIdentifier)
        $0.register(NewsCell.self, forCellWithReuseIdentifier: NewsCell.reusableIdentifier)
        $0.register(BannerCell.self, forCellWithReuseIdentifier: BannerCell.reusableIdentifier)
        $0.dataSource = self
        return $0
    }(UICollectionView(frame: view.frame, collectionViewLayout: createLayout()))

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(collectionView)
    }
    
    private func createLayout() -> UICollectionViewCompositionalLayout {
        UICollectionViewCompositionalLayout { section, _ in
            
            switch self.collectionData[section].type {
                case .story:
                    return self.createStorySection()
                case .message:
                    return self.createMessageSection()
                case .news:
                    return self.createNewsSection()
                case .banner:
                    return self.createBannerSection()
                }
            }
    }
    
    private func createStorySection() -> NSCollectionLayoutSection{
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                              heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .absolute(100),
                                               heightDimension: .absolute(104))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, repeatingSubitem: item, count: 1)
        group.contentInsets = .init(top: 0, leading: 0, bottom: 0, trailing: 20)
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.contentInsets = .init(top: 0, leading: 30, bottom: 46, trailing: 30)
        return section
    }
    
    private func createMessageSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                              heightDimension: .fractionalHeight(1))
        
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = .init(top: 0, leading: 0, bottom: 10, trailing: 0)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.9),
                                               heightDimension: .estimated(96))

        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, repeatingSubitem: item, count: 2)
        group.contentInsets = .init(top: 0, leading: 0, bottom: 0, trailing: 20)
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .groupPaging
        section.contentInsets = .init(top: 0, leading: 30, bottom: 46, trailing: 30)
        return section
    }
    
    private func createNewsSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                              heightDimension: .fractionalHeight(1))
        
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.8),
                                               heightDimension: .estimated(152))
        
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, repeatingSubitem: item, count: 1)
        group.contentInsets = .init(top: 0, leading: 0, bottom: 0, trailing: 20)
        
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .groupPaging
        section.contentInsets = .init(top: 0, leading: 30, bottom: 46, trailing: 30)
        return section
    }
    
    private func createBannerSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = .init(top: 0, leading: 0, bottom: 24, trailing: 0)
        
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .estimated(216))
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, repeatingSubitem: item, count: 1)
        group.contentInsets = .init(top: 0, leading: 30, bottom: 0, trailing: 30)
        
        let section = NSCollectionLayoutSection(group: group)
        return section
    }
}

extension RootViewController: UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        collectionData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        collectionData[section].items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let section = collectionData[indexPath.section]
        let item = section.items[indexPath.item]
        switch section.type {
        case .story:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: StoryCell.reusableIdentifier, for: indexPath) as! StoryCell
            cell.setupCell(item: item)
            return cell
        case .message:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: MessageCell.reusableIdentifier, for: indexPath) as! MessageCell
            cell.setupCell(item: item)
            return cell
        case .news:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: NewsCell.reusableIdentifier, for: indexPath) as! NewsCell
            cell.setupCell(item: item)
            return cell
        case .banner:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: BannerCell.reusableIdentifier, for: indexPath) as! BannerCell
            cell.setupCell(item: item)
            return cell
        }
    }

}
