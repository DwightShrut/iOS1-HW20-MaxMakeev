//
//  ViewController.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 23.08.2025.
//

import UIKit
import SnapKit

class AlbumsViewController: UIViewController {
    
    // MARK: - Outlets
    
    private lazy var collectionView: UICollectionView = {
        let layout = AlbumsLayout.createLayout()
        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )
        collectionView.register(
            MyAlbumsCell.self,
            forCellWithReuseIdentifier: MyAlbumsCell.identifier
        )
        collectionView.register(
            SharedAlbumsCell.self,
            forCellWithReuseIdentifier: SharedAlbumsCell.identifier
        )
        collectionView.register(
            MediaTypesCell.self,
            forCellWithReuseIdentifier: MediaTypesCell.identifier
        )
        collectionView.register(
            OthersCell.self,
            forCellWithReuseIdentifier: OthersCell.identifier
        )
        collectionView.register(
            HeaderCell.self,
            forSupplementaryViewOfKind:UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: HeaderCell.identifier
        )
        collectionView.delegate = self
        collectionView.dataSource = self
        return collectionView
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.largeTitleDisplayMode = .always
        title = "Альбомы"
        let addButton = UIBarButtonItem(
            image: UIImage(systemName: "plus"),
            style: .plain,
            target: nil,
            action: nil
        )
        navigationItem.leftBarButtonItem = addButton
        setupHierarchy()
        setupLayout()
    }
    
    // MARK: - Setup
    
    private func setupHierarchy() {
        view.addSubview(collectionView)
    }
    
    private func setupLayout() {
        collectionView.snp.makeConstraints { make in
            make.top.left.right.bottom.equalTo(view)
        }
    }
}

extension AlbumsViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        CellModel.modelArray[section].count
    }
    
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        switch indexPath.section {
        case 0:
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: MyAlbumsCell.identifier,
                for: indexPath
            ) as? MyAlbumsCell else { return UICollectionViewCell() }
            cell.configure(with: CellModel.modelArray[indexPath.section][indexPath.item])
            return cell
        case 1:
            if indexPath.row == 0 {
                guard let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: SharedAlbumsCell.identifier,
                    for: indexPath
                ) as? SharedAlbumsCell else { return UICollectionViewCell() }
                cell.configureFirstItem(with: CellModel.modelArray[indexPath.section][indexPath.item])
                return cell
            } else {
                guard let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: SharedAlbumsCell.identifier,
                    for: indexPath
                ) as? SharedAlbumsCell else { return UICollectionViewCell() }
                cell.configure(with: CellModel.modelArray[indexPath.section][indexPath.item])
                return cell
            }
        case 2:
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: MediaTypesCell.identifier,
                for: indexPath
            ) as? MediaTypesCell else { return UICollectionViewCell() }
            return cell
        default:
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: OthersCell.identifier,
                for: indexPath
            ) as? OthersCell else { return UICollectionViewCell() }
            return cell
        }
    }
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        CellModel.modelArray.count
    }
    func collectionView(
        _ collectionView: UICollectionView,
        viewForSupplementaryElementOfKind kind: String,
        at indexPath: IndexPath
    ) -> UICollectionReusableView {
        switch indexPath.section {
        case 0:
            guard let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: HeaderCell.identifier,
                for: indexPath
            ) as? HeaderCell else { return UICollectionReusableView() }
            header.configure(
                with: "Мои Альбомы",
                buttonText: "Все"
            )
            return header
        case 1:
            guard let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: HeaderCell.identifier,
                for: indexPath
            ) as? HeaderCell else { return UICollectionReusableView() }
            header.configure(
                with: "Общие Альбомы",
                buttonText: "Все"
            )
            return header
        case 2:
            guard let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: HeaderCell.identifier,
                for: indexPath
            ) as? HeaderCell else { return UICollectionReusableView() }
            header.configure(
                with: "Типы Медиафайлов",
                buttonText: ""
            )
            return header
        default:
            guard let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: HeaderCell.identifier,
                for: indexPath
            ) as? HeaderCell else { return UICollectionReusableView() }
            header.configure(
                with: "Другое",
                buttonText: ""
            )
            return header
        }
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath)
    {
        collectionView.deselectItem(at: indexPath, animated: true)
        switch indexPath.section {
        case 0:
            print("Нажата ячейка \(CellModel.modelArray[indexPath.section][indexPath.row].description ?? "Error! Unknown section") в разделе Мои Альбомы ")
        case 1:
            print("Нажата ячейка \(CellModel.modelArray[indexPath.section][indexPath.row].description ?? "Error! Unknown section") в разделе Общие Альбомы")
        case 2:
            print("Нажата ячейка \(CellModel.modelArray[indexPath.section][indexPath.row].description ?? "Error! Unknown section") в разделе ")
        default:
            print("Нажата ячейка \(CellModel.modelArray[indexPath.section][indexPath.row].description ?? "Error! Unknown section") в разделе Другое")
        }
    }
}

