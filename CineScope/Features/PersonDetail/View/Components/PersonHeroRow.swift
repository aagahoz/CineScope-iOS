//
//  PersonHeroRow.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit

/// Solda büyük görsel; sağda Born, Age|Died, Place of Birth
final class PersonHeroRow: UIView {

    private let avatar = PersonAvatarView()

    private let bornRow  = InfoRow(iconSystemName: "calendar.circle", title: L.PersonDetail.born)
    private let ageRow   = InfoRow(iconSystemName: "clock",           title: L.PersonDetail.age)
    private let placeRow = InfoRow(iconSystemName: "mappin.and.ellipse", title: L.PersonDetail.placeOfBirth)

    private let rightStack = UIStackView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func setup() {
        avatar.translatesAutoresizingMaskIntoConstraints = false

        rightStack.axis = .vertical
        rightStack.spacing = 10
        rightStack.translatesAutoresizingMaskIntoConstraints = false
        rightStack.addArrangedSubview(bornRow)
        rightStack.addArrangedSubview(HairlineDivider())
        rightStack.addArrangedSubview(ageRow)
        rightStack.addArrangedSubview(HairlineDivider())
        rightStack.addArrangedSubview(placeRow)

        let h = UIStackView(arrangedSubviews: [avatar, rightStack])
        h.axis = .horizontal
        h.spacing = 16
        h.alignment = .top
        h.translatesAutoresizingMaskIntoConstraints = false

        addSubview(h)
        NSLayoutConstraint.activate([
            h.topAnchor.constraint(equalTo: topAnchor),
            h.leadingAnchor.constraint(equalTo: leadingAnchor),
            h.trailingAnchor.constraint(equalTo: trailingAnchor),
            h.bottomAnchor.constraint(equalTo: bottomAnchor),

            avatar.widthAnchor.constraint(equalToConstant: 140),
            avatar.heightAnchor.constraint(equalToConstant: 180)
        ])
    }

    func configure(imageURL: URL?, birthday: String?, deathday: String?, placeOfBirth: String?) {
        avatar.setImage(url: imageURL)

        // Born
        if let bDate = birthday?.yyyyMMddToDate {
            bornRow.setValue(bDate.longStyle)
            bornRow.isHidden = false
        } else {
            bornRow.setValue(nil)
            bornRow.isHidden = true
        }

        // Age or Died
        if let bDate = birthday?.yyyyMMddToDate, let dDate = deathday?.yyyyMMddToDate {
            let diedText = dDate.longStyle
            let age = bDate.age(until: dDate)
            ageRow.setTitle(L.PersonDetail.died, iconSystemName: "skull")
            ageRow.setValue(age != nil ? "\(diedText)  (\(L.PersonDetail.aged(age!)))" : diedText)
            ageRow.isHidden = false
        } else if let bDate = birthday?.yyyyMMddToDate {
            if let age = bDate.age(until: Date()) {
                ageRow.setTitle(L.PersonDetail.age, iconSystemName: "clock")
                ageRow.setValue("\(age)")
                ageRow.isHidden = false
            } else {
                ageRow.setValue(nil)
                ageRow.isHidden = true
            }
        }else {
            ageRow.setValue(nil)
            ageRow.isHidden = true
        }

        // Place
        if let place = placeOfBirth?.trimmedNonEmpty {
            placeRow.setValue(place)
            placeRow.isHidden = false
        } else {
            placeRow.setValue(nil)
            placeRow.isHidden = true
        }

        rightStack.isHidden = bornRow.isHidden && ageRow.isHidden && placeRow.isHidden
    }
}
