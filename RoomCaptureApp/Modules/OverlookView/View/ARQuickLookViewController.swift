//
//  ARQuickLookViewController.swift
//  RoomCaptureApp
//
//  Created by Naina  on 10/06/2024.
//

import Foundation
import UIKit
import SwiftUI


class ARQuickLookViewController: UIViewController {
    
    private let modelFileURL: URL
    var endCaptureCallback: () -> Void
    
    init(modelFileURL: URL, endCaptureCallback: @escaping () -> Void) {
        self.modelFileURL = modelFileURL
        self.endCaptureCallback = endCaptureCallback
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let arQuickLookView = ARQuickLookView(modelFile: modelFileURL, endCaptureCallback: endCaptureCallback)
        let hostingController = UIHostingController(rootView: arQuickLookView)
        
        addChild(hostingController)
        hostingController.view.frame = view.bounds
        view.addSubview(hostingController.view)
        hostingController.didMove(toParent: self)
    }
}
