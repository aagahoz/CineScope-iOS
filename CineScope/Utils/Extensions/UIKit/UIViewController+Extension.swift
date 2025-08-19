//
//  UIViewController+Extension.swift
//  CineScope
//
//  Created by Agah Ozdemir on 12.08.2025.
//

import UIKit

extension UIViewController {
    func topMostViewController() -> UIViewController {
        if let presentedVC = self.presentedViewController {
            return presentedVC.topMostViewController()
        } else if let navVC = self as? UINavigationController {
            return navVC.visibleViewController?.topMostViewController() ?? navVC
        } else if let tabVC = self as? UITabBarController {
            return tabVC.selectedViewController?.topMostViewController() ?? tabVC
        } else {
            return self
        }
    }
}
