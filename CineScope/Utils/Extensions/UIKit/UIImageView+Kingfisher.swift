//
//  UIImageView+Kingfisher.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit
import Kingfisher

// MARK: - Helpers

private extension CGSize {
    /// Negatif/0 değerleri engelle
    var safe: CGSize {
        CGSize(width: max(1, width), height: max(1, height))
    }
}

private extension KingfisherError {
    /// Reuse nedeniyle indirme iptal edildi mi?
    var isTaskCancelled: Bool {
        switch self {
        case .requestError(let reason):
            // Kingfisher >=7: .taskCancelled
            if "\(reason)".localizedCaseInsensitiveContains("cancel") { return true }
            return false
        default:
            // Bazı sürümlerde mesaj description’da geçer
            return localizedDescription.localizedCaseInsensitiveContains("cancel")
        }
    }

    /// Gelen cevap artık bu imageView için geçerli değil mi?
    var isNotCurrentSourceTask: Bool {
        switch self {
        case .imageSettingError(let reason):
            // Kingfisher >=7: .notCurrentSourceTask
            if "\(reason)".localizedCaseInsensitiveContains("not") &&
                "\(reason)".localizedCaseInsensitiveContains("current") { return true }
            return false
        default:
            // Yine de description’ı tarayalım
            return localizedDescription.localizedCaseInsensitiveContains("not the one currently expected") ||
                   localizedDescription.localizedCaseInsensitiveContains("not current source")
        }
    }
}

// MARK: - Image Loading

extension UIImageView {

    /// Performans odaklı resim yükleme (downsampling + optional fade).
    /// Reuse yarışlarını düzgün yönetir ve konsol gürültüsünü filtreler.
    ///
    /// - Parameters:
    ///   - url: Görsel URL
    ///   - placeholder: Yüklenene kadar gösterilecek görsel
    ///   - animate: Yumuşak fade geçişi
    ///   - fallbackSize: `bounds == .zero` olduğunda kullanılacak mantıklı boyut
    func setImage(
        with url: URL?,
        placeholder: UIImage? = nil,
        animate: Bool = true,
        fallbackSize: CGSize = CGSize(width: 200, height: 300) // poster için makul
    ) {
        // Eski işi iptal et (reuse sırasında yarış olmasın)
        kf.cancelDownloadTask()

        // Placeholder’ı hemen göster (flicker azaltır)
        self.image = placeholder

        // Hedef boyut: mevcut bounds ya da fallback (POINT cinsinden!)
        let baseSizePoints = (bounds.size == .zero ? fallbackSize : bounds.size).safe
        let processor = DownsamplingImageProcessor(size: baseSizePoints)

        var options: KingfisherOptionsInfo = [
            .processor(processor),
            .scaleFactor(UIScreen.main.scale),
            .keepCurrentImageWhileLoading,
            .cacheOriginalImage
            // .backgroundDecode, // İstersen tekrar açıp deneyebilirsin
        ]
        if animate { options.append(.transition(.fade(0.2))) }

        kf.setImage(
            with: url,
            placeholder: placeholder,
            options: options
        ) { result in
            if case .failure(let error) = result {
                #if DEBUG
                // Reuse & "not current" benign uyarıları yok say
                if let kfError = error as? KingfisherError {
                    if kfError.isTaskCancelled || kfError.isNotCurrentSourceTask { return }
                }
                // Geri kalanları gerçek hata olarak logla
                print("🖼️ KF real fail:", error.localizedDescription, url?.absoluteString ?? "")
                #endif
            }
        }
    }

    /// Liste kartları / posterler için pratik yardımcı.
    func setPosterImage(url: URL?, placeholder: UIImage? = nil, animate: Bool = true) {
        // ~2:3 oran (senin kartlarına uygun)
        let w = UIScreen.main.bounds.width - 32
        let fallback = CGSize(width: w, height: w * 3.0 / 2.0)
        setImage(with: url, placeholder: placeholder, animate: animate, fallbackSize: fallback)
    }

    /// Backdrop (16:9) için pratik yardımcı.
    func setBackdropImage(url: URL?, placeholder: UIImage? = nil, animate: Bool = true) {
        let w = UIScreen.main.bounds.width
        let fallback = CGSize(width: w, height: w * 9.0 / 16.0)
        // setImage(...) içindeki options’tan cacheOriginalImage’ı detay için çıkarmak istersen:
        // ayrı bir overload/flag ile orada .cacheOriginalImage eklemeyebilirsin.
        setImage(with: url, placeholder: placeholder, animate: animate, fallbackSize: fallback)
    }
}

import UIKit

extension UIImage {
    static func initialPlaceholder(
        for name: String,
        size: CGSize,
        backgroundColor: UIColor = .systemGray5,
        textColor: UIColor = .secondaryLabel
    ) -> UIImage {
        let initial = String(name.prefix(1)).uppercased()

        // Kare/portre tüm oranlarda iyi görünsün diye dinamik font
        let base = min(size.width, size.height)
        let fontSize = max(14, base * 0.56)
        let font = UIFont.systemFont(ofSize: fontSize, weight: .bold)

        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { ctx in
            backgroundColor.setFill()
            ctx.fill(CGRect(origin: .zero, size: size))

            let paragraph = NSMutableParagraphStyle()
            paragraph.alignment = .center

            let attributes: [NSAttributedString.Key: Any] = [
                .font: font,
                .foregroundColor: textColor,
                .paragraphStyle: paragraph
            ]

            // Metni tam ortaya yerleştir
            let textSize = initial.size(withAttributes: attributes)
            let rect = CGRect(
                x: (size.width - textSize.width) / 2.0,
                y: (size.height - textSize.height) / 2.0,
                width: textSize.width,
                height: textSize.height
            )
            initial.draw(in: rect, withAttributes: attributes)
        }
    }
}

extension CGSize {
    func nonZero(or fallback: CGSize) -> CGSize {
        (width > 0 && height > 0) ? self : fallback
    }
}
