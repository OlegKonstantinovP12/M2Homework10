//
//  CollectionSection.swift
//  M2Homework10
//
//  Created by Oleg Konstantinov on 30.11.2025.
//

import Foundation

enum SectionType {
    case story, message, news, banner
}

struct CollectionSection: Identifiable{
    let id: String = UUID().uuidString
    let type: SectionType
    let items: [CollectionItem]
    

    static func mockData() -> [CollectionSection] {
        
        let storyItems = [
            CollectionItem(image: "img1", name: "Name1"),
            CollectionItem(image: "img2", name: "Name2"),
            CollectionItem(image: "img3", name: "Name3"),
            CollectionItem(image: "img4", name: "Name4"),
            CollectionItem(image: "img2", name: "Name2"),
            CollectionItem(image: "img3", name: "Name3")
        ]
        
        let messageItems = [
            CollectionItem(image: "img1", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
            CollectionItem(image: "img2", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
            CollectionItem(image: "img3", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
            CollectionItem(image: "img4", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
            CollectionItem(image: "img5", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
        ]
        
        let newsItems = [
            CollectionItem(image: "news1", header: "Заголовок", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
            CollectionItem(image: "news2", header: "Заголовок2", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
            CollectionItem(image: "news3", header: "Заголовок3", text: "Lorem ipsum dolor sit amet, consectetur adipisicing elit"),
        ]
        
        let bannerItems = [
            CollectionItem(image: "banner1"),
            CollectionItem(image: "banner2"),
            CollectionItem(image: "banner3"),
        ]
        
        let storySection = CollectionSection(type: .story, items: storyItems)
        let messageSection = CollectionSection(type: .message, items: messageItems)
        let newsSection = CollectionSection(type: .news, items: newsItems)
        let bannersSection = CollectionSection(type: .banner, items: bannerItems)
        
        return [storySection, messageSection, newsSection, bannersSection]
    }
}

struct CollectionItem: Identifiable{
    let id: String = UUID().uuidString
    let image: String
    var header: String? = nil
    var name: String? = nil
    var text: String? = nil
}
