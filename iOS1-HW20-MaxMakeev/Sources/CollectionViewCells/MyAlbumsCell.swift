//
//  MyAlbumsCell.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 27.08.2025.
//

import UIKit
import SnapKit

class MyAlbumsCell: UICollectionViewCell {
    
    static let identifier = "MyAlbumsCell"
    
    // MARK: - Adaptive Size Properties
    
    private var adaptiveImageSize: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return screenWidth * 0.45
    }
    
    // MARK: - Outlets
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFill
        view.layer.cornerRadius = 8
        view.clipsToBounds = true
        return view
    }()
    
    private lazy var descriptionTitle: UILabel = {
        let title = UILabel()
        title.font = .systemFont(ofSize: 16)
        title.numberOfLines = 2
        title.lineBreakMode = .byTruncatingTail
        return title
    }()
    
    private lazy var countValue: UILabel = {
        let value = UILabel()
        value.font = .systemFont(ofSize: 14, weight: .light)
        value.textColor = .systemGray
        return value
    }()
    
    private lazy var viewStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.alignment = .fill
        return stack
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
        addSubview(imageView)
        viewStack.addArrangedSubview(descriptionTitle)
        viewStack.addArrangedSubview(countValue)
        addSubview(viewStack)
        
    }
    
    private func setupLayout() {
        imageView.snp.makeConstraints { make in
            make.top.left.right.equalTo(contentView)
            make.width.height.equalTo(adaptiveImageSize)
        }
        viewStack.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(8)
            make.left.equalTo(imageView)
            make.bottom.equalTo(contentView)
        }
    }
    
    // MARK: - Configurate
    
    func configure(with viewModel: CellModel) {
        imageView.image = viewModel.image
        descriptionTitle.text = viewModel.description
        countValue.text = String(Int.random(in: 1...100))
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageView.image = nil
        descriptionTitle.text = nil
        countValue.text = nil
    }
}
