//
//  SceneDelegate.swift
//  ObservationTest
//
//  Created by doremin on 8/8/25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        
        window?.rootViewController = UITabBarController(tabs: [
            UITab(
                title: "Home",
                image: UIImage(systemName: "house"),
                identifier: "Home",
                viewControllerProvider: { _ in
                    UINavigationController(rootViewController: HomeViewController())
                }
            ),
            UITab(
                title: "Settings",
                image: UIImage(systemName: "gear"),
                identifier: "Settings",
                viewControllerProvider: { _ in
                    UIViewController()
                }
            ),
            {
                let searchTab = UISearchTab(
                    viewControllerProvider: { _ in
                        UINavigationController(rootViewController: SearchViewController())
                    }
                )
                
                // If true, the search controller is automatically activated.
                // When the cancel button is clicked, the previous tab is restored.
                searchTab.automaticallyActivatesSearch = true
                
                return searchTab
            }()
        ])
        window?.makeKeyAndVisible()
    }
}
