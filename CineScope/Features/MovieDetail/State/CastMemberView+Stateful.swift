//
//  CastMembersView+Stateful.swift
//  CineScope
//
//  Created by Agah Ozdemir on 5.08.2025.
//

import UIKit

extension CastMembersView: StatefulView {
    typealias DataType = [CastMember]

    func render(state: ViewState<[CastMember]>) {
        switch state {
        case .idle:
            break
        case .loading:
            showLoading()
        case .success(let data):
            configure(with: data)
        case .empty:
            showEmpty()
        case .error(let message):
            showError(message)
        }
    }
}
