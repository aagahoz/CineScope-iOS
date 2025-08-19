//
//  StatefulView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

protocol StatefulView {
    associatedtype DataType

    func render(state: ViewState<DataType>)
}
