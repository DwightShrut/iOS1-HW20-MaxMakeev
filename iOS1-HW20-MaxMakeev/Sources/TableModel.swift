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
        TableModel(image: TableImages.video, title: TableTitle.videos),
        TableModel(image: TableImages.selfie, title: TableTitle.selfie),
        TableModel(image: TableImages.livePhoto, title: TableTitle.livePhoto),
        TableModel(image: TableImages.portrets, title: TableTitle.portrets),
        TableModel(image: TableImages.pano, title: TableTitle.pano),
        TableModel(image: TableImages.shots, title: TableTitle.shots),
        TableModel(image: TableImages.animated, title: TableTitle.animated)
    ]
    
    static let othersModelArray: [TableModel] = [
        TableModel(image: TableImages.hiden, title: TableTitle.hiden),
        TableModel(image: TableImages.deleted, title: TableTitle.deleted),
        TableModel(image: TableImages.duplicates, title: TableTitle.duplicates),
        TableModel(image: TableImages.checks, title: TableTitle.checks),
        TableModel(image: TableImages.illustrations, title: TableTitle.illustrations),
        TableModel(image: TableImages.saved, title: TableTitle.saved),
        TableModel(image: TableImages.viewed, title: TableTitle.viewed),
        TableModel(image: TableImages.documents, title: TableTitle.documents),
        TableModel(image: TableImages.imported, title: TableTitle.imported)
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

enum TableTitle {
    static let videos = "Видео"
    static let selfie =  "Селфи"
    static let livePhoto = "Фото Live Photo"
    static let portrets = "Портреты"
    static let pano = "Панорамы"
    static let shots = "Снимки экрана"
    static let animated = "Анимированные"
    static let hiden = "Скрытые"
    static let deleted = "Недавно удаленные"
    static let duplicates = "Дубликаты"
    static let checks = "Чеки"
    static let illustrations = "Иллюстрации"
    static let saved = "Недавно сохраненные"
    static let viewed = "Недавно просмотренно"
    static let documents = "Документы"
    static let imported = "Импортировано"
}
