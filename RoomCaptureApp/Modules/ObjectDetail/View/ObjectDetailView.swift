//
//  ObjectDetailView.swift
//  RoomCaptureApp
//
//  Created by Naina  on 09/06/2024.
//

import UIKit
import SceneKit

class ObjectDetailView: BaseView {
    
    var modelString: String?
    
    lazy var wrapperView: UIView = {
        let view = UIView()
        return view
    }()
    
    lazy var previewButton: UIButton = {
        let btn = UIButton()
        btn.setTitle("Show in AR View", for: .normal)
        btn.backgroundColor = .black
        btn.layer.cornerRadius = 10
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(preview3DObjectClicked), for: .touchUpInside)
        return btn
    }()
    
    lazy var sceneView: SCNView = {
        let scnView = SCNView()
        scnView.translatesAutoresizingMaskIntoConstraints = false
        return scnView
    }()
    
    var preview3DObjectTapped: ((String) -> Void)?
    
    override func setupView() {
        self.addSubview(wrapperView)
        [previewButton, sceneView].forEach { wrapperView.addSubview($0) }
        setupConstraint()
    }
    
    func setupConstraint() {
        wrapperView.anchor(top: self.safeAreaLayoutGuide.topAnchor, leading: self.leadingAnchor, bottom: self.safeAreaLayoutGuide.bottomAnchor, trailing: self.trailingAnchor)
        wrapperView.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        sceneView.anchor(top: wrapperView.topAnchor, leading: self.leadingAnchor, bottom:  previewButton.topAnchor, trailing: self.trailingAnchor, padding: .init(top: 100, left: 16, bottom: 100, right: 16))
        sceneView.heightAnchor.constraint(equalToConstant: 400).isActive = true
        previewButton.anchor(top: nil, leading: wrapperView.leadingAnchor, bottom: wrapperView.bottomAnchor, trailing: wrapperView.trailingAnchor, padding: .init(top: 20, left: 16, bottom: 20, right: 16))
        previewButton.heightAnchor.constraint(equalToConstant: 60).isActive = true
    }
    
    func setupScene(modelGot: String) {
        sceneView.scene?.rootNode.removeFromParentNode()
        
        guard let model = SCNScene(named: modelGot) else {
            print("Failed to load the model")
            return
        }
        modelString = modelGot
        
        sceneView.showsStatistics = false
        sceneView.allowsCameraControl = true
        sceneView.backgroundColor = .white
        
        model.rootNode.childNodes.forEach { node in
            node.geometry?.materials.forEach { material in
                material.fillMode = .fill
                material.isDoubleSided = true
                material.lightingModel = .physicallyBased
            }
        }
        
        let lightNode = SCNNode()
        lightNode.light = SCNLight()
        lightNode.light?.type = .ambient
        lightNode.light?.color = UIColor.white
//        lightNode.position = SCNVector3(x: 0, y: 0, z: 0)
        model.rootNode.addChildNode(lightNode)
        
        let ambientLightNode = SCNNode()
        ambientLightNode.light = SCNLight()
        ambientLightNode.light?.type = .ambient
        ambientLightNode.light?.color = UIColor.darkGray
        model.rootNode.addChildNode(ambientLightNode)
        
        sceneView.scene = model
    }
    
    
    @objc func preview3DObjectClicked() {
        preview3DObjectTapped?(modelString ?? "")
    }
}
