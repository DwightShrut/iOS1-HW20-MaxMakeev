//
//  Model.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 27.08.2025.
//
import UIKit

struct CellModel {
    var image: UIImage?
    var topRightImage: UIImage?
    var topLeftImage: UIImage?
    var bottomRightImage: UIImage?
    var bottomLeftImage: UIImage?
    var description: String?
    var fromTitle: String?
}

extension CellModel: Hashable {
    static let modelArray = [
        [CellModel(
            image: Images.portret,
            description: "Sea portrets",
        ),
         CellModel(
            image: Images.piknik,
            description: "Outdoor trip",
         ),
         CellModel(
            image: Images.table,
            description: "Work shots",
         ),
         CellModel(
            image: Images.drive,
            description: "Best in car",
         ),
         CellModel(
            image: Images.trip,
            description: "Adventures with friends",
         ),
         CellModel(
            image: Images.redCar,
            description: "Retro cars"
         ),
         CellModel(
            image: Images.su,
            description: "Battle airplains",
         ),
         CellModel(
            image: Images.folowMe,
            description: "Memorise moments",
         ),
         CellModel(
            image: Images.musicFestival,
            description: "Music festival"
         ),
         CellModel(
            image: Images.teamMates,
            description: "Team mates",
         ),
         CellModel(
            image: Images.seaInMirror,
            description: "Sea trip",
         ),
         CellModel(
            image: Images.moscow,
            description: "Cities"
         )],
        [CellModel(
            topRightImage: Images.family2,
            topLeftImage: Images.family3,
            bottomRightImage: Images.family1,
            bottomLeftImage: Images.family4,
            description: "Moments with family",
            fromTitle: "From You"
        ),
         CellModel(
            image: Images.fieldMountain,
            description: "Travel in mountains",
            fromTitle: "From Jane"
         ),
         CellModel(
            image: Images.kvizz,
            description: "Kvizz evening",
            fromTitle: "From Mike"
         ),
         CellModel(
            image: Images.mark,
            description: "City walk",
            fromTitle: "From Mark"
         ),
         CellModel(
            image: Images.wedding,
            description: "July and Max Wedding",
            fromTitle: "From You"
         ),
         CellModel(
            image: Images.pets,
            description: "New friends",
            fromTitle: "From You"
         ),
         CellModel(
            image: Images.seaNight,
            description: "Sea nights",
            fromTitle: "From Anna"
         ),
         CellModel(
            image: Images.pilot,
            description: "Pilot photos",
            fromTitle: "From Alex"
         ),
         CellModel(
            image: Images.mountain,
            description: "Best mountain shots",
            fromTitle: "From You"
         ),
         CellModel(
            image: Images.window,
            description: "View from window",
            fromTitle: "From You"
         ),
         CellModel(
            image: Images.turckey,
            description: "Turckey travel",
            fromTitle: "From Valentina"
         )],
        [CellModel()],
        [CellModel()]
    ]
}

enum Images {
    static let portret = UIImage(named: "portret")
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
}

