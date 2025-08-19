//
//  MovieMetaInfoView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import UIKit

final class MovieMetaInfoView: UIView {

    private let gridStack = UIStackView()
    var items: [MetaInfoItemView] = []

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        gridStack.axis = .vertical
        gridStack.spacing = 12
        gridStack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(gridStack)

        NSLayoutConstraint.activate([
            gridStack.topAnchor.constraint(equalTo: topAnchor),
            gridStack.bottomAnchor.constraint(equalTo: bottomAnchor),
            gridStack.leadingAnchor.constraint(equalTo: leadingAnchor),
            gridStack.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }

    func configure(with detail: MovieDetail, trait: UITraitCollection) {
        gridStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        let countryName = detail.productionCountries?.first?.name
        let countryCode = detail.productionCountries?.first?.iso3166_1
        let countryLabel = MetaInfoUtil.shortName(for: countryName, code: countryCode)

        // Dil kodunu (ör. "en") ekranda kullanıcı diline göre isimle göster
        // Örn: en → “English”, tr → “Turkish” (sistem dili TR ise “İngilizce”, “Türkçe” vb.)
        let languageDisplay: String? = {
            let code = detail.originalLanguage.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            guard !code.isEmpty else { return nil }
            // Apple’ın yerelleştirilmiş dil adı
            return Locale.current.localizedString(forLanguageCode: code)?.capitalized
        }()

        var views: [MetaInfoItemView] = []

        if let budget = detail.budget, budget > 0 {
            views.append(MetaInfoItemView(
                iconName: "banknote",
                title: L.MovieDetail.budget,
                value: formatCurrency(budget)
            ))
        }

        if let revenue = detail.revenue, revenue > 0 {
            views.append(MetaInfoItemView(
                iconName: "chart.bar",
                title: L.MovieDetail.revenue,
                value: formatCurrency(revenue)
            ))
        }

        if isValidText(languageDisplay) {
            views.append(MetaInfoItemView(
                iconName: "globe.americas",
                title: L.MovieDetail.language,
                value: languageDisplay!
            ))
        }

        if isValidText(countryLabel) {
            views.append(MetaInfoItemView(
                emoji: MetaInfoUtil.flag(for: countryName),
                title: L.MovieDetail.language,
                value: countryLabel
            ))
        }

        // Grid kırılımı (compact: 2 sütun, geniş: 4 sütun)
        let isCompact = trait.horizontalSizeClass == .compact
        let columnCount = isCompact ? 2 : 4

        var rowStack = createRowStack()
        for (index, view) in views.enumerated() {
            rowStack.addArrangedSubview(view)
            let isRowEnd = (index + 1) % columnCount == 0 || index == views.count - 1
            if isRowEnd {
                gridStack.addArrangedSubview(rowStack)
                if index != views.count - 1 {
                    rowStack = createRowStack()
                }
            }
        }

        isHidden = views.isEmpty
    }

    private func createRowStack() -> UIStackView {
        let row = UIStackView()
        row.axis = .horizontal
        row.spacing = 12
        row.distribution = .fillEqually
        return row
    }

    private func isValidText(_ text: String?) -> Bool {
        guard let t = text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !t.isEmpty,
              t != "-" else { return false }
        return true
    }

    private func formatCurrency(_ amount: Int) -> String {
        let million = Double(amount) / 1_000_000
        return String(format: "$%.1fM", million)
    }
}
