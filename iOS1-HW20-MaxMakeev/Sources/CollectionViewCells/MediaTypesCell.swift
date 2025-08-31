//
//  MediaTypesCell.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 29.08.2025.
//

import UIKit

class MediaTypesCell: UICollectionViewCell {
    static let identifier = "MediaTypesCell"
    
    // MARK: - Outlets
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.dataSource = self
        tableView.delegate = self
        return tableView
    }()
    
    // MARK: - Identifiers
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupHierarchy()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError( "init(coder:) has not been implemented" )
    }
    
    // MARK: - Setup
    
    private func setupHierarchy() {
        contentView.addSubview(tableView)
    }
    
    private func setupLayout() {
        tableView.snp.makeConstraints { make in
            make.top.left.right.bottom.equalTo(contentView)
        }
    }
}

extension MediaTypesCell: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        TableModel.mediaTypeModelArray.count
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell = UITableViewCell(
            style: .value1,
            reuseIdentifier: "DefaultCell"
        )
        cell.imageView?.image = TableModel.mediaTypeModelArray[indexPath.row].image
        cell.textLabel?.text = TableModel.mediaTypeModelArray[indexPath.row].title
        cell.detailTextLabel?.text = String(Int.random(in: 10...150))
        cell.accessoryType = .disclosureIndicator
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        print("Нажата ячейка \(TableModel.mediaTypeModelArray[indexPath.row].title) в разделе Типы Медиафайлов")
    }
}
