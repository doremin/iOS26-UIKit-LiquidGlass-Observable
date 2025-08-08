//
//  SearchViewController.swift
//  ObservationTest
//
//  Created by doremin on 8/8/25.
//

import UIKit

final class SearchViewController: UIViewController {
    
    let searchController = UISearchController(searchResultsController: nil)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.searchController = searchController
    }
}
