//
//  ToastManager.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import UIKit

final class ToastManager {
    static let shared = ToastManager()
    private init() {}

    func show(
        message: String,
        type: ToastType = .info,
        duration: ToastDuration = .short,
        position: ToastPosition = .bottom
    ) {
        DispatchQueue.main.async {
            guard
                let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                let window = windowScene.windows.first(where: { $0.isKeyWindow })
            else {
                print("❌ Toast gösterilemedi: uygun pencere bulunamadı.")
                return
            }

            let toast = ToastView(message: message, type: type)
            toast.alpha = 0
            window.addSubview(toast)
            Self.currentToast = toast
            toast.translatesAutoresizingMaskIntoConstraints = false

            let positionConstraint: NSLayoutConstraint
            switch position {
            case .bottom:
                positionConstraint = toast.bottomAnchor.constraint(
                    equalTo: window.safeAreaLayoutGuide.bottomAnchor,
                    constant: position.verticalOffset
                )
            case .top:
                positionConstraint = toast.topAnchor.constraint(
                    equalTo: window.safeAreaLayoutGuide.topAnchor,
                    constant: position.verticalOffset
                )
            }

            NSLayoutConstraint.activate([
                toast.leadingAnchor.constraint(equalTo: window.leadingAnchor, constant: 24),
                toast.trailingAnchor.constraint(equalTo: window.trailingAnchor, constant: -24),
                positionConstraint
            ])

            UIView.animate(withDuration: 0.3, animations: {
                toast.alpha = 1
            }) { _ in
                if let delay = duration.timeInterval {
                    UIView.animate(withDuration: 0.3, delay: delay, options: [], animations: {
                        toast.alpha = 0
                    }) { _ in
                        toast.removeFromSuperview()
                    }
                }
            }
        }
    }
}

extension ToastManager {
    // Aynı anda tek toast tutalım
    private static weak var currentToast: UIView?

    /// Hata nesnesinden uygun toast'ı gösterir
    func show(error: Error, position: ToastPosition = .bottom) {
        // NetworkError ise kendi mesaj/tipini kullan
        if let netErr = error as? NetworkError, let message = netErr.toastMessage {
            // eski tostu kaldır
            Self.currentToast?.removeFromSuperview()
            Self.currentToast = nil
            show(message: message, type: netErr.toastType, duration: .short, position: position)
            return
        }

        // URLError fallback
        if let urlErr = error as? URLError {
            switch urlErr.code {
            case .notConnectedToInternet, .networkConnectionLost:
                Self.currentToast?.removeFromSuperview()
                show(message: "İnternet bağlantısı yok.", type: .error, duration: .short, position: position)
                return
            case .timedOut:
                Self.currentToast?.removeFromSuperview()
                show(message: "İstek zaman aşımına uğradı.", type: .warning, duration: .short, position: position)
                return
            case .cancelled:
                return // iptal -> toast yok
            default:
                break
            }
        }

        // Genel fallback
        Self.currentToast?.removeFromSuperview()
        show(message: "Bir hata oluştu.", type: .warning, duration: .short, position: position)
    }
}
