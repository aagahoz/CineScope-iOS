//
//  PersonDetailPalette.swift
//  CineScope
//
//  Created by Agah Ozdemir on 14.08.2025.
//

import UIKit

enum PersonDetailPalette {
    private static let CATALOG = "PersonDetailColors"

    // Zemin
    static var screenBackground: UIColor { color(in: CATALOG, "ScreenBackground") ?? .systemBackground }
    static var cardBackground: UIColor { color(in: CATALOG, "CardBackground") ?? .secondarySystemBackground }

    // Metin
    static var titleText: UIColor { color(in: CATALOG, "TitleText") ?? .label }
    static var bodyText: UIColor { color(in: CATALOG, "BodyText") ?? .label }
    static var secondaryText: UIColor { color(in: CATALOG, "SecondaryText") ?? .secondaryLabel }

    // Ayırıcı
    static var hairline: UIColor { color(in: CATALOG, "Hairline") ?? .separator }

    // Link/chip
    static var chipBackground: UIColor { color(in: CATALOG, "ChipBackground") ?? UIColor.label.withAlphaComponent(0.25) }
    static var chipText: UIColor { color(in: CATALOG, "ChipText") ?? .white }
    static var linkIconTint: UIColor { color(in: CATALOG, "LinkIconTint") ?? .systemBlue }

    // Galeri
    static var galleryTitleText: UIColor { color(in: CATALOG, "GalleryTitleText") ?? .label }
    static var galleryPlaceholderBG: UIColor { color(in: CATALOG, "GalleryPlaceholderBG") ?? .secondarySystemBackground }

    // Bio gradyan
    static var bioGradientEnd: UIColor { color(in: CATALOG, "BioGradientEnd") ?? UIColor.systemBackground.withAlphaComponent(0.28) }

    // Aksanlar
    static var accent: UIColor { color(in: CATALOG, "Accent") ?? .systemTeal }
    static var accentMuted: UIColor { color(in: CATALOG, "AccentMuted") ?? UIColor.systemTeal.withAlphaComponent(0.25) }

    // Avatar ring
    static var avatarRingStart: UIColor { color(in: CATALOG, "AvatarRingStart") ?? .systemPurple }
    static var avatarRingMid: UIColor { color(in: CATALOG, "AvatarRingMid") ?? .systemBlue }
    static var avatarRingEnd: UIColor { color(in: CATALOG, "AvatarRingEnd") ?? .systemTeal }

    // Shimmer
    static var shimmerLight: UIColor { color(in: CATALOG, "ShimmerLight") ?? .secondarySystemBackground }
    static var shimmerDark: UIColor { color(in: CATALOG, "ShimmerDark") ?? .systemBackground }

    // Diğer (opsiyonel)
    static var starYellow: UIColor { color(in: CATALOG, "StarYellow") ?? .systemYellow }
}
