//
//  SharedAlbumsCell.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 29.08.2025.
//

import UIKit

class SharedAlbumsCell: UICollectionViewCell {
    
    static let identifier: String = "SharedAlbumsCell"
    
    // MARK: - Outlets
    
    private lazy var imageView = UIImageView()
    
    private lazy var topLeftImageView = UIImageView()
    private lazy var topRightImageView = UIImageView()
    private lazy var bottomLeftImageView = UIImageView()
    private lazy var bottomRightImageView = UIImageView()
    
    private lazy var firstStackView = UIStackView()
    private lazy var secondStackView = UIStackView()
    
    private lazy var descriptionTitle = UILabel()
    private lazy var fromTitle = UILabel()
    
    // MARK: - Initializers
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupHierarchy()
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError( "init(coder:) has not been implemented" )
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 8
        imageView.clipsToBounds = true
        
        topLeftImageView.contentMode = .scaleAspectFill
        topLeftImageView.layer.cornerRadius = 42.5
        topLeftImageView.clipsToBounds = true
        
        topRightImageView.contentMode = .scaleAspectFill
        topRightImageView.layer.cornerRadius = 42.5
        topRightImageView.clipsToBounds = true
        
        bottomLeftImageView.contentMode = .scaleAspectFill
        bottomLeftImageView.layer.cornerRadius = 42.5
        bottomLeftImageView.clipsToBounds = true
        
        bottomRightImageView.contentMode = .scaleAspectFill
        bottomRightImageView.layer.cornerRadius = 42.5
        bottomRightImageView.clipsToBounds = true
        
        firstStackView.axis = .horizontal
        firstStackView.spacing = 8
        firstStackView.distribution = .fillEqually
        
        secondStackView.axis = .horizontal
        secondStackView.spacing = 8
        secondStackView.distribution = .fillEqually
        
        descriptionTitle.font = .systemFont(ofSize: 16)
        fromTitle.font = .systemFont(ofSize: 14)
    }
    
    private func setupHierarchy() {
        firstStackView.addArrangedSubview(topLeftImageView)
        firstStackView.addArrangedSubview(topRightImageView)
        secondStackView.addArrangedSubview(bottomLeftImageView)
        secondStackView.addArrangedSubview(bottomRightImageView)
        contentView.addSubview(firstStackView)
        contentView.addSubview(secondStackView)
        contentView.addSubview(imageView)
        contentView.addSubview(descriptionTitle)
        contentView.addSubview(fromTitle)
    }
    
    private func setupLayout() {
        imageView.snp.makeConstraints { make in
            make.top.leading.trailing.equalTo(contentView)
            make.width.height.equalTo(180)
        }
        
        descriptionTitle.snp.makeConstraints { make in
            make.top.equalTo(secondStackView.snp.bottom).offset(8)
        }
        
        fromTitle.snp.makeConstraints { make in
            make.top.equalTo(descriptionTitle.snp.bottom)
        }
        
        firstStackView.snp.makeConstraints { make in
            make.top.leading.right.equalTo(contentView)
            make.height.equalTo(85)
        }
        
        secondStackView.snp.makeConstraints { make in
            make.left.right.equalTo(contentView)
            make.top.equalTo(firstStackView.snp.bottom).offset(8)
            make.height.equalTo(85)
        }
    }
    
    // MARK: - Configurating
    
    func configure(with viewModel: CellModel) {
        imageView.image = viewModel.image
        descriptionTitle.text = viewModel.description
        fromTitle.text = viewModel.fromTitle
    }
    
    func configureFirstItem(with viewModel: CellModel) {
        topLeftImageView.image = viewModel.topLeftImage
        topRightImageView.image = viewModel.topRightImage
        bottomLeftImageView.image = viewModel.bottomLeftImage
        bottomRightImageView.image = viewModel.bottomRightImage
        descriptionTitle.text = viewModel.description
        fromTitle.text = viewModel.fromTitle
    }
    
    override func prepareForReuse() {
        imageView.image = nil
        topLeftImageView.image = nil
        topRightImageView.image = nil
        bottomLeftImageView.image = nil
        bottomRightImageView.image = nil
        descriptionTitle.text = nil
        fromTitle.text = nil
    }
}
