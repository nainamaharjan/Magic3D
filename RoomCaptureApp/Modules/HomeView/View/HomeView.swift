//
//  HomeView.swift
//  RoomCaptureApp
//
//  Created by Naina  on 09/06/2024.
//

import UIKit
import SceneKit

class HomeView: BaseView {
    
    lazy var wrapperView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    lazy var title: UILabel = {
        let label = UILabel()
        label.text = "Magi3D"
        label.font = UIFont.systemFont(ofSize: 30, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var exampleLabel: UILabel = {
        let label = UILabel()
        label.text = "Try these preview"
        label.font = UIFont.systemFont(ofSize: 20)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var generateByDevice: UIButton = {
        let btn = UIButton()
        btn.setTitle("Generate with Device", for: .normal)
        btn.backgroundColor = .black
        btn.layer.cornerRadius = 10
        btn.addTarget(self, action: #selector(generateByDeviceClicked), for: .touchUpInside)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    lazy var generateByPrompt: UIButton = {
        let btn = UIButton()
        btn.setTitle("Generate with Prompt", for: .normal)
        btn.backgroundColor = .black
        btn.layer.cornerRadius = 10
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(generateByPromptClicked), for: .touchUpInside)
        return btn
    }()
    
    lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 100, height: 100)
        layout.minimumInteritemSpacing = 10
        layout.minimumLineSpacing = 10
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.register(ObjectDetailCollectionViewCell.self, forCellWithReuseIdentifier: "ImageCell")
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        return collectionView
    }()
    
    lazy var sceneView: SCNView = {
        let scnView = SCNView()
        scnView.translatesAutoresizingMaskIntoConstraints = false
        return scnView
    }()
    
    var generateByDeviceAction: (() -> Void)?
    var generateByPromptAction: (() -> Void)?
    
    var showPreview: ((String) -> Void)?
    
    override func setupView() {
        self.addSubview(wrapperView)
        [title, exampleLabel, generateByDevice, generateByPrompt, collectionView, sceneView].forEach { wrapperView.addSubview($0) }
        setupConstraint()
        setupScene()
    }
    
    func setupConstraint() {
        wrapperView.anchor(top: self.safeAreaLayoutGuide.topAnchor, leading: self.leadingAnchor, bottom: self.safeAreaLayoutGuide.bottomAnchor, trailing: self.trailingAnchor)
        wrapperView.centerYAnchor.constraint(equalTo: self.centerYAnchor).isActive = true
        title.anchor(top: wrapperView.topAnchor, leading: nil, bottom:  sceneView.topAnchor, trailing: nil, padding: .init(top: 0, left: 16, bottom: 20, right: 16))
        title.centerXAnchor.constraint(equalTo: wrapperView.centerXAnchor).isActive = true
        sceneView.anchor(top: title.bottomAnchor, leading: self.leadingAnchor, bottom:  exampleLabel.topAnchor, trailing: self.trailingAnchor, padding: .init(top: 20, left: 16, bottom: 50, right: 16))
        sceneView.heightAnchor.constraint(equalToConstant: 300).isActive = true
        
        exampleLabel.anchor(top: sceneView.bottomAnchor, leading: wrapperView.leadingAnchor, bottom: collectionView.topAnchor, trailing: wrapperView.trailingAnchor, padding: .init(top: 20, left: 16, bottom: 20, right: 16))
        // CollectionView
        collectionView.anchor(top: exampleLabel.bottomAnchor, leading: wrapperView.leadingAnchor, bottom: generateByDevice.topAnchor, trailing: wrapperView.trailingAnchor, padding: .init(top: 20, left: 16, bottom: 50, right: 16))
        collectionView.heightAnchor.constraint(equalToConstant: 100).isActive = true
        // Button
        generateByDevice.anchor(top: collectionView.bottomAnchor, leading: wrapperView.leadingAnchor, bottom: generateByPrompt.topAnchor, trailing: wrapperView.trailingAnchor, padding: .init(top: 20, left: 16, bottom: 20, right: 16))
        generateByDevice.heightAnchor.constraint(equalToConstant: 60).isActive = true
        generateByPrompt.anchor(top: generateByDevice.bottomAnchor, leading: wrapperView.leadingAnchor, bottom: nil, trailing: wrapperView.trailingAnchor, padding: .init(top: 20, left: 16, bottom: 0, right: 16))
        generateByPrompt.heightAnchor.constraint(equalToConstant: 60).isActive = true
    }
    
    
    func setupScene() {
        sceneView.scene?.rootNode.removeFromParentNode()
        
        guard let model = SCNScene(named: "building.usdz") else {
            print("Failed to load the model")
            return
        }
        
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
    
    
    @objc func generateByPromptClicked() {
        generateByPromptAction?()
    }
    
    @objc func generateByDeviceClicked() {
        generateByDeviceAction?()
    }
}

extension HomeView: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 6 // Adjust the number of items as needed
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageCell", for: indexPath) as! ObjectDetailCollectionViewCell
        cell.configure(with: getImage(index: indexPath.item))
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        showPreview?(get3dModel(index: indexPath.item))
    }
    
    
    func get3dModel(index: Int) -> String{
        switch index {
        case 0:
            return "bench.usdz"
        case 1:
            return "dragon.usdz"
        case 2:
            return "coffee.usdz"
        case 3:
            return "mask.usdz"
        case 4:
            return "building.usdz"
        case 5:
            return "chair.usdz"
        default:
            return "building.usdz"
        }
    }
    
    func getImage(index: Int) -> String{
        switch index {
        case 0:
            return "bench"
        case 1:
            return "dragon"
        case 2:
            return "coffee"
        case 3:
            return "mask"
        case 4:
            return "building"
        case 5:
            return "chair"
        default:
            return "building"
        }
    }
    
    
}
