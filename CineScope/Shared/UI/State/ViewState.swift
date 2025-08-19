//
//  ViewState.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

enum ViewState<T> {
    case idle
    case loading
    case success(T)
    case empty
    case error(String)
}
