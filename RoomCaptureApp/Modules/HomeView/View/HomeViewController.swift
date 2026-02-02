//
//  HomeViewController.swift
//  RoomCaptureApp
//
//  Created by Naina  on 09/06/2024.
//


import UIKit

class HomeViewController: UIViewController{
    
    var viewModel = GenerateViewModel()
    var contentView = HomeView()
    
    override func viewDidLoad() {
        view.backgroundColor = Colors.secondaryColor
        view.addSubview(contentView)
        contentView.fillSuperview()
        bindView()
    }
    
    func bindViewModel() {
    }
    
    func bindView() {
        contentView.generateByPromptAction = { [weak self] in
            guard let self = self else { return }
            let vc = GenerateViewController()
            self.navigationController?.pushViewController(GenerateViewController(), animated: true)
        }
        
        contentView.generateByDeviceAction = { [weak self] in
            guard let self = self else { return }
            let vc = ObjectScannerController()
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
        contentView.showPreview = { [weak self] model in
            guard let self = self else { return }
            let vc = ObjectDetailController()
            vc.model = model
            vc.preview3DObjectTapped = { _ in
                let modelWithoutExtension = self.removeFileExtension(from: model)
                self.presentARQuickLook(modelGot: modelWithoutExtension)
            }
            self.present(vc, animated: true)
        }
        
    }
    
    func presentARQuickLook(modelGot: String) {
        guard let modelFileURL = Bundle.main.url(forResource: modelGot, withExtension: "usdz") else {
            print("Model file not found")
            return
        }
        
        let arQuickLookViewController = ARQuickLookViewController(modelFileURL: modelFileURL) {
            print("Quick Look dismissed")
        }
        
        arQuickLookViewController.endCaptureCallback = {[weak self] in
            guard let self = self else { return }
            arQuickLookViewController.dismiss(animated: true)
        }
        
        arQuickLookViewController.modalPresentationStyle = .fullScreen
        
        self.present(arQuickLookViewController, animated: true, completion: nil)
    }
    
    func removeFileExtension(from filename: String) -> String {
        return (filename as NSString).deletingPathExtension
    }
}
