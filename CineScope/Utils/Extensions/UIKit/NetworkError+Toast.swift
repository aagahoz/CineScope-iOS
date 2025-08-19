//
//  NetworkError+Toast.swift
//  CineScope
//
//  Created by Agah Ozdemir on 9.08.2025.
//

import Foundation
import UIKit

extension NetworkError {
    var toastMessage: String? {
        switch self {
        case .badURL, .invalidResponse:
            return "Beklenmedik bir iletişim hatası."
        case .httpStatus(let code):
            switch code {
                case 401: return "Yetkilendirme hatası (401)."
                case 404: return "İçerik bulunamadı (404)."
                case 429: return "Çok fazla istek (429). Biraz sonra tekrar dene."
                case 500...599: return "Sunucu hatası. Lütfen tekrar dene."
                default: return "Sunucu hatası (\(code))."
            }
        case .decoding:
            return "Veri işlenirken bir sorun oluştu."
        case .underlying(let error):
            if let urlError = error as? URLError {
                switch urlError.code {
                case .notConnectedToInternet, .networkConnectionLost:
                    return "İnternet bağlantısı yok."
                case .timedOut:
                    return "İstek zaman aşımına uğradı."
                case .cancelled:
                    return nil
                default:
                    break
                }
            }
            return "Bilinmeyen bir hata oluştu."
        }
    }

    var toastType: ToastType {
        switch self {
        case .httpStatus(let code):
            if code == 401 || code == 404 { return .warning }
            if (500...599).contains(code) { return .error }
            return .warning
        case .decoding:
            return .warning
        case .badURL, .invalidResponse, .underlying:
            return .error
        }
    }
}
