//
//  AlbumsLayout.swift
//  iOS1-HW20-MaxMakeev
//
//  Created by Макс Макеев on 09.09.2025.
//
import UIKit

final class AlbumsLayout {
    
    // MARK: - Adaptive Sizing
    
    private static var screenWidth: CGFloat {
        UIScreen.main.bounds.width
    }
    
    private static var adaptiveItemWidth: CGFloat {
        return screenWidth / 2
    }
    
    private static var adaptiveItemHeight: CGFloat {
            return screenWidth * 0.6
    }
    
    private static var adaptiveSpacing: CGFloat {
        return 8
    }

    
    static func createLayout() -> UICollectionViewCompositionalLayout {
        return UICollectionViewCompositionalLayout { sectionIndex, _ in
            switch sectionIndex {
            case 0:
                let itemSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1),
                    heightDimension: .fractionalHeight(1)
                )
                let layoutItem = NSCollectionLayoutItem(layoutSize: itemSize)
                layoutItem.contentInsets = NSDirectionalEdgeInsets(
                    top: 0,
                    leading: adaptiveSpacing / 2,
                    bottom: 0,
                    trailing: 0
                )
                
                let groupSize = NSCollectionLayoutSize(
                    widthDimension: .estimated(adaptiveItemWidth * 0.95),
                    heightDimension: .estimated(adaptiveItemHeight * 2)
                )
                let layoutGroup = NSCollectionLayoutGroup.vertical(
                    layoutSize: groupSize,
                    subitem: layoutItem,
                    count: 2
                )
                layoutGroup.interItemSpacing = .fixed(adaptiveSpacing)
                
                let layoutSection = NSCollectionLayoutSection(group: layoutGroup)
                layoutSection.orthogonalScrollingBehavior = .continuous
                
                let layoutSectionHeaderSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(0.93),
                    heightDimension: .estimated(80)
                )
                let layoutSectionHeader = NSCollectionLayoutBoundarySupplementaryItem(
                    layoutSize: layoutSectionHeaderSize,
                    elementKind: UICollectionView.elementKindSectionHeader,
                    alignment: .top
                )
                
                layoutSection.boundarySupplementaryItems = [layoutSectionHeader]
                
                layoutSection.contentInsets = NSDirectionalEdgeInsets(
                    top: 0,
                    leading: 0,
                    bottom: 0,
                    trailing: 0
                )
                return layoutSection
            case 1:
                let itemSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1),
                    heightDimension: .fractionalHeight(1)
                )
                let layoutItem = NSCollectionLayoutItem(layoutSize: itemSize)
                layoutItem.contentInsets = .init(
                    top: 0,
                    leading: adaptiveSpacing / 2,
                    bottom: 0,
                    trailing: adaptiveSpacing / 2
                )
                
                let groupSize = NSCollectionLayoutSize(
                    widthDimension: .absolute(adaptiveItemWidth),
                    heightDimension: .absolute(adaptiveItemHeight)
                )
                let layoutGroup = NSCollectionLayoutGroup.horizontal(
                    layoutSize: groupSize,
                    subitems: [layoutItem]
                )
                
                let layoutSection = NSCollectionLayoutSection(group: layoutGroup)
                layoutSection.orthogonalScrollingBehavior = .continuous
                
                let layoutSectionHeaderSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(0.93),
                    heightDimension: .estimated(80)
                )
                let layoutSectionHeader = NSCollectionLayoutBoundarySupplementaryItem(
                    layoutSize: layoutSectionHeaderSize,
                    elementKind: UICollectionView.elementKindSectionHeader,
                    alignment: .top
                )
                
                layoutSection.boundarySupplementaryItems = [layoutSectionHeader]
                
                layoutSection.contentInsets = NSDirectionalEdgeInsets(
                    top: 0,
                    leading: 0,
                    bottom: 0,
                    trailing: adaptiveSpacing
                )
                return layoutSection
            case 2:
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                                      heightDimension: .fractionalHeight(1))
                let layOutItem = NSCollectionLayoutItem(layoutSize: itemSize)
                layOutItem.contentInsets = NSDirectionalEdgeInsets(
                    top: adaptiveSpacing / 2, 
                    leading: 0, 
                    bottom: adaptiveSpacing / 2, 
                    trailing: 0
                )
                
                let adaptiveRowHeight: CGFloat = 44
                let groupSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1),
                    heightDimension: .absolute(adaptiveRowHeight)
                )
                let layoutGroup = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [layOutItem])
                
                let sectionLayout = NSCollectionLayoutSection(group: layoutGroup)
                let layoutSectionHeaderSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(0.93),
                    heightDimension: .estimated(80)
                )
                let layoutSectionHeader = NSCollectionLayoutBoundarySupplementaryItem(
                    layoutSize: layoutSectionHeaderSize,
                    elementKind: UICollectionView.elementKindSectionHeader,
                    alignment: .top
                )
                sectionLayout.boundarySupplementaryItems = [layoutSectionHeader]
                sectionLayout.contentInsets = NSDirectionalEdgeInsets(
                    top: 0, 
                    leading: adaptiveSpacing, 
                    bottom: adaptiveSpacing / 2, 
                    trailing: adaptiveSpacing
                )
                return sectionLayout
            default:
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1),
                                                      heightDimension: .fractionalHeight(1))
                let layOutItem = NSCollectionLayoutItem(layoutSize: itemSize)
                layOutItem.contentInsets = NSDirectionalEdgeInsets(
                    top: adaptiveSpacing / 2, 
                    leading: 0, 
                    bottom: adaptiveSpacing / 2, 
                    trailing: 0
                )
                
                let adaptiveRowHeight: CGFloat = 44
                let groupSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1),
                    heightDimension: .absolute(adaptiveRowHeight)
                )
                let layoutGroup = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [layOutItem])
                
                let sectionLayout = NSCollectionLayoutSection(group: layoutGroup)
                let layoutSectionHeaderSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(0.93),
                    heightDimension: .estimated(80)
                )
                let layoutSectionHeader = NSCollectionLayoutBoundarySupplementaryItem(
                    layoutSize: layoutSectionHeaderSize,
                    elementKind: UICollectionView.elementKindSectionHeader,
                    alignment: .top
                )
                sectionLayout.boundarySupplementaryItems = [layoutSectionHeader]
                sectionLayout.contentInsets = NSDirectionalEdgeInsets(
                    top: 0, 
                    leading: adaptiveSpacing, 
                    bottom: adaptiveSpacing / 2, 
                    trailing: adaptiveSpacing
                )
                return sectionLayout
            }
        }
    }
}
