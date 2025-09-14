//
//  Model.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 27.08.2025.
//
import UIKit

struct CellModel {
    var cellType: CellType
    var image: UIImage?
    var topRightImage: UIImage?
    var topLeftImage: UIImage?
    var bottomRightImage: UIImage?
    var bottomLeftImage: UIImage?
    var description: String?
    var fromTitle: String?
    var title: String?
}

extension CellModel: Hashable {
    static let modelArray = [
        [CellModel(
            cellType: .myAlbums,
            image: Images.portrait,
            description: Titles.seaPortrets,
        ),
         CellModel(
            cellType: .myAlbums,
            image: Images.piknik,
            description: Titles.outdoorTrip,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.table,
            description: Titles.workShots,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.drive,
            description: Titles.bestInCar,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.trip,
            description: Titles.adventuresWithFriends,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.redCar,
            description: Titles.retroCars
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.su,
            description: Titles.battleAirplains,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.folowMe,
            description: Titles.memories,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.musicFestival,
            description: Titles.musicFestival
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.teamMates,
            description: Titles.teamMates,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.seaInMirror,
            description: Titles.seaTrip,
         ),
         CellModel(
            cellType: .myAlbums,
            image: Images.moscow,
            description: Titles.cities
         )],
        [CellModel(
            cellType: .sharedAlbums,
            topRightImage: Images.family2,
            topLeftImage: Images.family3,
            bottomRightImage: Images.family1,
            bottomLeftImage: Images.family4,
            description: Titles.momentsWithFamily,
            fromTitle: Titles.fromYou
        ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.fieldMountain,
            description: Titles.travelInMountains,
            fromTitle: Titles.fromJane
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.kvizz,
            description: Titles.KvizzEvening,
            fromTitle: Titles.fromMike
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.mark,
            description: Titles.cityWalk,
            fromTitle: Titles.fromMark
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.wedding,
            description: Titles.julyAndMaxWedding,
            fromTitle: Titles.fromYou
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.pets,
            description: Titles.newFriends,
            fromTitle: Titles.fromYou
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.seaNight,
            description: Titles.seaNights,
            fromTitle: Titles.fromAnna
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.pilot,
            description: Titles.pilotPhotos,
            fromTitle: Titles.fromAlex
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.mountain,
            description: Titles.bestMountainShots,
            fromTitle: Titles.fromYou
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.window,
            description: Titles.viewFromWindow,
            fromTitle: Titles.fromYou
         ),
         CellModel(
            cellType: .sharedAlbums,
            image: Images.turckey,
            description: Titles.turckeyTravel,
            fromTitle: Titles.fromValentina
         )],
        [CellModel(
            cellType: .mediaTypes,
            image: Images.video,
            title: Titles.videos
        ),
         CellModel(
            cellType: .mediaTypes,
            image: Images.selfie,
            title: Titles.selfie
         ),
         CellModel(
            cellType: .mediaTypes,
            image: Images.livePhoto,
            title: Titles.livePhoto
         ),
         CellModel(
            cellType: .mediaTypes,
            image: Images.portrets,
            title: Titles.portrets
         ),
         CellModel(
            cellType: .mediaTypes,
            image: Images.pano,
            title: Titles.pano
         ),
         CellModel(
            cellType: .mediaTypes,
            image: Images.shots,
            title: Titles.shots
         ),
         CellModel(
            cellType: .mediaTypes,
            image: Images.animated,
            title: Titles.animated
         )],
        [CellModel(
            cellType: .others,
            image: Images.hiden,
            title: Titles.hiden
        ),
         CellModel(
            cellType: .others,
            image: Images.deleted,
            title: Titles.deleted
         ),
          CellModel(
            cellType: .others,
            image: Images.duplicates,
            title: Titles.duplicates
          ),
          CellModel(
            cellType: .others,
            image: Images.checks,
            title: Titles.checks
          ),
          CellModel(
            cellType: .others,
            image: Images.illustrations,
            title: Titles.illustrations
          ),
          CellModel(
            cellType: .others,
            image: Images.saved,
            title: Titles.saved
          ),
          CellModel(
            cellType: .others,
            image: Images.viewed,
            title: Titles.viewed
          ),
          CellModel(
            cellType: .others,
            image: Images.documents,
            title: Titles.documents
          ),
          CellModel(
            cellType: .others,
            image: Images.imported,
            title: Titles.imported)]
    ]
}

enum CellType: String {
    case myAlbums = "MyAlbumsCell"
    case sharedAlbums = "SharedAlbumsCell"
    case mediaTypes = "MediaTypesCollectionViewCell"
    case others = "OthersCell"
}

enum Images {
    
    // MARK: - 1 Section
    
    static let portrait = UIImage(named: "portrait")
    static let piknik = UIImage(named: "piknik")
    static let table = UIImage(named: "workTable")
    static let drive = UIImage(named: "drive")
    static let trip = UIImage(named: "trip")
    static let redCar = UIImage(named: "redCar")
    static let su = UIImage(named: "su_27")
    static let folowMe = UIImage(named: "folowMe")
    static let musicFestival = UIImage(named: "musicFestival")
    static let teamMates = UIImage(named: "teamMates")
    static let seaInMirror = UIImage(named: "seaInMirror")
    static let moscow = UIImage(named: "moscow")
    
    // MARK: - 2 Section
    
    static let family1 = UIImage(named: "family1")
    static let family2 = UIImage(named: "family2")
    static let family3 = UIImage(named: "family3")
    static let family4 = UIImage(named: "family4")
    static let fieldMountain = UIImage(named: "fieldMountain")
    static let seaNight = UIImage(named: "seaNight")
    static let wedding = UIImage(named: "wedding")
    static let kvizz = UIImage(named: "kvizz")
    static let mark = UIImage(named: "mark")
    static let mountain = UIImage(named: "mountain")
    static let pets = UIImage(named: "pets")
    static let pilot = UIImage(named: "pilot")
    static let window = UIImage(named: "window")
    static let turckey = UIImage(named: "turckey")
    
    // MARK: - 3 and 4 Sections
    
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

enum Titles {
    static let seaPortrets = "Sea portrets"
    static let outdoorTrip = "Outdoor trip"
    static let workShots = "Work shots"
    static let bestInCar = "Best in car"
    static let adventuresWithFriends = "Adventures with friends"
    static let retroCars = "Retro cars"
    static let battleAirplains = "Battle airplains"
    static let memories = "Memorise moments"
    static let musicFestival = "Music festival"
    static let teamMates = "Team mates"
    static let seaTrip = "Sea trip"
    static let cities = "Cities"
    static let momentsWithFamily = "Moments with family"
    static let fromYou = "From You"
    static let travelInMountains = "Travel in mountains"
    static let fromJane = "From Jane"
    static let KvizzEvening = "Kvizz evening"
    static let fromMike = "From Mike"
    static let cityWalk = "City walk"
    static let fromMark = "From Mark"
    static let julyAndMaxWedding = "July and Max Wedding"
    static let newFriends = "New friends"
    static let seaNights = "Sea nights"
    static let fromAnna = "From Anna"
    static let pilotPhotos = "Pilot photos"
    static let fromAlex = "From Alex"
    static let bestMountainShots = "Best mountain shots"
    static let viewFromWindow = "View from window"
    static let turckeyTravel = "Turckey travel"
    static let fromValentina = "From Valentina"
    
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
