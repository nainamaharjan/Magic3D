//
//  ObjectScannerController.swift
//  RoomCaptureApp
//
//  Created by Naina  on 20/05/2024.
//

import Foundation
import UIKit
import SwiftUI


class ObjectScannerController: UIViewController {
    
    lazy var contentView = UIHostingController(rootView: ContentView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addChild(contentView)
        view.addSubview(contentView.view)
        setupConstraint()
    }
    
    deinit {
        contentView.removeFromParent()
        print("deinit called on ObjectScannerController")
    }
    
    func setupConstraint() {
        contentView.view.fillSuperview()
    }
    
}
