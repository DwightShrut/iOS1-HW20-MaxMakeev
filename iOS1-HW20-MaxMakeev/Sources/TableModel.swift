//
//  TableModel.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 31.08.2025.
//

import UIKit

struct TableModel: Hashable {
    var image: UIImage?
    var title: String
}

extension TableModel {
    static let mediaTypeModelArray: [TableModel] = [
        TableModel(image: TableImages.video, title: "Видео"),
        TableModel(image: TableImages.selfie, title: "Селфи"),
        TableModel(image: TableImages.livePhoto, title: "Фото Live Photo"),
        TableModel(image: TableImages.portrets, title: "Портреты"),
        TableModel(image: TableImages.pano, title: "Панорамы"),
        TableModel(image: TableImages.shots, title: "Снимки экрана"),
        TableModel(image: TableImages.animated, title: "Анимированные")
    ]
    
    static let othersModelArray: [TableModel] = [
        TableModel(image: TableImages.hiden, title: "Скрытые"),
        TableModel(image: TableImages.deleted, title: "Недавно удаленные"),
        TableModel(image: TableImages.duplicates, title: "Дубликаты"),
        TableModel(image: TableImages.checks, title: "Чеки"),
        TableModel(image: TableImages.illustrations, title: "Иллюстрации"),
        TableModel(image: TableImages.saved, title: "Недавно сохраненные"),
        TableModel(image: TableImages.viewed, title: "Недавно просмотренно"),
        TableModel(image: TableImages.documents, title: "Документы"),
        TableModel(image: TableImages.imported, title: "Импортировано")
    ]
}

enum TableImages {
    static let video = UIImage(systemName: "video")
    static let selfie =  UIImage(systemName: "person.crop.square")
    static let livePhoto = UIImage(systemName: "livephoto")
    static let portrets =  UIImage(systemName: "f.cursive.circle")
    static let pano =  UIImage(systemName: "pano")
    static let shots =  UIImage(systemName: "camera.viewfinder")
    static let animated =  UIImage(systemName: "square.stack.3d.forward.dottedline")
    static let hiden = UIImage(systemName: "eye.slash")
    static let deleted = UIImage(systemName: "trash")
    static let duplicates = UIImage(systemName: "square.on.square")
    static let checks = UIImage(systemName: "cart")
    static let illustrations = UIImage(systemName: "scribble")
    static let saved = UIImage(systemName: "square.and.arrow.down.badge.clock")
    static let viewed = UIImage(systemName: "eye")
    static let documents = UIImage(systemName: "text.document")
    static let imported = UIImage(systemName: "square.and.arrow.down")
}
