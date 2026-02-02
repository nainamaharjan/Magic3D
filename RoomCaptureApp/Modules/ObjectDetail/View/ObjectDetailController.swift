//
//  ObjectDetailController.swift
//  RoomCaptureApp
//
//  Created by Naina  on 09/06/2024.
//

import Foundation
import UIKit

class ObjectDetailController: UIViewController{
    
    var contentView = ObjectDetailView()
    
    var model: String!
    
    var preview3DObjectTapped: ((String) -> Void)?
    
    override func viewDidLoad() {
        view.backgroundColor = Colors.secondaryColor
        view.addSubview(contentView)
        contentView.fillSuperview()
        contentView.setupScene(modelGot: model)
        bindView()
    }
    
    func bindViewModel() {
    }
    
    func bindView() {
        contentView.preview3DObjectTapped = { [weak self]  modelGot in
            guard let self = self else { return }
            self.dismiss(animated: true)
            preview3DObjectTapped?(modelGot)
        }
    }
}
