//
//  MediaTypesCollectionViewCell.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 09.09.2025.
//

import UIKit
import SnapKit

class MediaTypesCollectionViewCell: UICollectionViewCell {
    static let identifier = "MediaTypesCollectionViewCell"
    
    // MARK: - Outlets
    
    private lazy var iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17)
        label.textColor = .label
        return label
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        label.text = String(Int.random(in: 10...150))
        return label
    }()
    
    private lazy var accessoryIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "chevron.right")
        imageView.tintColor = .secondaryLabel
        return imageView
    }()
    
    private lazy var separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        return view
    }()
    
    // MARK: - Initializers
    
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
        contentView.addSubview(separatorView)
        contentView.addSubview(iconImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(accessoryIcon)
    }
    
    private func setupLayout() {
        separatorView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(1)
        }
        
        iconImageView.snp.makeConstraints { make in
            make.top.leading.bottom.equalToSuperview()
        }
        
        titleLabel.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview()
            make.leading.equalTo(iconImageView.snp.trailing).offset(10)
        }
        
        countLabel.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview()
            make.trailing.equalTo(accessoryIcon.snp.leading).offset(-10)
        }
        
        accessoryIcon.snp.makeConstraints { make in
            make.trailing.equalToSuperview()
            make.top.equalToSuperview().offset(8)
            
        }
    }
    
    // MARK: - Configurate
    
    func configure(with viewModel: CellModel) {
        iconImageView.image = viewModel.image
        titleLabel.text = viewModel.title
    }
    
    override func prepareForReuse() {
        iconImageView.image = nil
        titleLabel.text = nil
    }
}
