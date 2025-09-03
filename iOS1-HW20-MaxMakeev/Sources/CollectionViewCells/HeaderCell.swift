//
//  HeaderCell.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 28.08.2025.
//

import UIKit
import SnapKit

class HeaderCell: UICollectionReusableView {
    static let identifier = "HeaderCell"
    
    // MARK: - Outlets
    
    private lazy var separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        return view
    }()
    
    private lazy var label: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 25, weight: .bold)
        return label
    }()
    
    private lazy var button: UIButton = {
        let button = UIButton()
        button.setTitleColor(.systemBlue, for: .normal)
        button.setTitle("Все", for: .normal)
        return button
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
        addSubview(separatorView)
        addSubview(label)
        addSubview(button)
    }
    
    private func setupLayout() {
        separatorView.snp.makeConstraints { make in
            make.left.right.equalTo(self)
            make.height.equalTo(1)
        }
        
        label.snp.makeConstraints { make in
            make.bottom.equalTo(self)
            make.top.equalTo(self).offset(8)
            make.left.equalTo(self)
        }
        
        button.snp.makeConstraints { make in
            make.top.equalTo(self).offset(8)
            make.right.equalTo(self)
        }
    }
    
    // MARK: - Configure
    
    func configure(with text: String, buttonText: String) {
        button.setTitle(buttonText, for: .normal)
        label.text = text
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        label.text = nil
        button.setTitle(nil, for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
    }
}

