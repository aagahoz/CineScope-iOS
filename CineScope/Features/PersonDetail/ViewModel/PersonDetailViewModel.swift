//
//  PersonDetailViewModel.swift
//  CineScope
//
//  Created by Agah Ozdemir on 11.08.2025.
//

import UIKit
import Kingfisher

final class PersonDetailViewModel {
    private let personID: Int
    private let service: PersonDetailServiceProtocol
    var onStateChange: ((ViewState<PersonDetail>) -> Void)?
    var onImagesChange: (([URL]) -> Void)?
    private(set) var currentDetail: PersonDetail?

    init(personID: Int, service: PersonDetailServiceProtocol = TMDBNetworkManager.shared) {
        self.personID = personID
        self.service = service
    }

    func fetch() {
        onStateChange?(.loading)
        Task { [weak self] in
            guard let self else { return }
            do {
                async let detailTask: PersonDetail = service.getPersonDetail(
                    personID: personID,
                    language: .preferredThenEnglish
                )
                async let imagesTask: PersonImagesResponse = service.getPersonImages(personID: personID)

                let detail = try await detailTask
                currentDetail = detail

                if Self.isEffectivelyEmpty(detail: detail) {
                    onStateChange?(.empty)
                } else {
                    onStateChange?(.success(detail))
                }

                let images = try await imagesTask
                let urls: [URL] = images.profiles
                    .map { TMDBNetworkManager.makeImageURL(path: $0.filePath, size: .w500) }
                    .compactMap { $0 }
                onImagesChange?(urls)

            } catch {
                ToastManager.shared.show(error: error, position: .bottom)
                onStateChange?(.error("Failed to load person details."))
                onImagesChange?([])
            }
        }
    }

    private static func isEffectivelyEmpty(detail: PersonDetail) -> Bool {
        let name = detail.base.name?.trimmedNonEmpty
        let bio = detail.biography?.trimmedNonEmpty
        let dob = detail.birthday?.trimmedNonEmpty
        let pob = detail.placeOfBirth?.trimmedNonEmpty
        let hasImage = detail.base.profilePath?.isEmpty == false
        let dod = detail.deathday?.trimmedNonEmpty
        return name == nil && bio == nil && dob == nil && pob == nil && !hasImage && dod == nil
    }
}
