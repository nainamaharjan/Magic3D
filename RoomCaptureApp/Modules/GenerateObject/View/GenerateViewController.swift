//
//  GenerateViewController.swift
//  RoomCaptureApp
//
//  Created by Naina  on 20/04/2024.
//

import UIKit

class GenerateViewController: UIViewController{
    
    var viewModel = GenerateViewModel()
    var contentView = GenerateView()
    
    
    var completeGeneration: (() -> Void)?
    
    
    override func viewDidLoad() {
        view.backgroundColor = Colors.secondaryColor
        self.navigationController?.isNavigationBarHidden = false
        view.addSubview(contentView)
        contentView.fillSuperview()
        bindViewModel()
        bindView()
    }
    
    
    @objc func generateByPromptClicked() {
        
    }

    
    func bindViewModel() {
        
        viewModel.showHud = { [weak self] in
            guard let self = self else { return }
            HUD.show(self)
        }
        
        viewModel.dismissHud = { [weak self] in
            guard let self = self else { return }
            HUD.hide(self) { _ in
                //
            }
        }
        
        viewModel.errorGot = { [weak self] errorGot in
            guard let self = self else { return }
            Banner.show(status: .error, title: "", message: errorGot)
        }
        
    }
    
    func bindView() {
        contentView.generateClickedAction = { [weak self ] (promptText, styletext)in
            guard let self = self else { return }
            self.viewModel.fetchObject(promt: promptText, style: styletext)
        }

        
        
    }
}
