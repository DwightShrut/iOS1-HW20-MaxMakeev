//
//  TabBarViewController.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 26.08.2025.
//

import UIKit

final class TabBarViewController: UITabBarController, UITabBarControllerDelegate {
    
    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        delegate = self
        setupTabBarController()
        SetupControllers()
    }
    
    // MARK: - Setup
    
    private func setupTabBarController() {
        tabBar.tintColor = .systemBlue
        tabBar.backgroundColor = .darkGray
    }
    
    private func SetupControllers() {
        let library = UINavigationController(rootViewController: LibraryViewController())
        let libraryItem = UITabBarItem(
            title: "Библиотека",
            image: UIImage(systemName: "photo.on.rectangle"),
            selectedImage: UIImage(systemName: "photo.on.rectangle.fill")
        )
        library.tabBarItem = libraryItem
        library.navigationBar.prefersLargeTitles = true
        
        let forYou = UINavigationController(rootViewController: ForYouViewController())
        let forYouItem = UITabBarItem(
            title: "Для вас",
            image: UIImage(systemName: "heart.text.square"),
            selectedImage: UIImage(systemName: "heart.text.square.fill")
        )
        forYou.tabBarItem = forYouItem
        forYou.navigationBar.prefersLargeTitles = true
        
        let albums = UINavigationController(rootViewController: AlbumsViewController())
        let albumsItem = UITabBarItem(
            title: "Альбомы",
            image: UIImage(systemName: "square.stack"),
            selectedImage: UIImage(systemName: "square.stack.fill")
        )
        albums.tabBarItem = albumsItem
        albums.navigationBar.prefersLargeTitles = true
        
        let search = UINavigationController(rootViewController: SearchViewController())
        let searchItem = UITabBarItem(
            title: "Поиск",
            image: UIImage(systemName: "magnifyingglass"),
            selectedImage: UIImage(systemName: "magnifyingglass")
        )
        search.tabBarItem = searchItem
        search.navigationBar.prefersLargeTitles = true
        
        let controllers = [library, forYou, albums, search]
        self.setViewControllers(controllers, animated: true)
    }
}
