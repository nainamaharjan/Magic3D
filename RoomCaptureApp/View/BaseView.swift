//
//  BaseView.swift
//  BigFanzBusiness
//
//  Created by Maharjan on 14/01/2023.
//

import UIKit

class BaseView: UIView {
   
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
        setupView()
    }
    
    func setupView() { }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupView()
        fatalError("init(coder:) has not been implemented")
    }
    
}
