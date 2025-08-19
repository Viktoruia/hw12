//
//  buttonClass.swift
//  hw12
//
//  Created by Виктория  on 19.08.25.
//

import UIKit
class ButtomCustom: UIButton {
    
    override init(frame: CGRect) {
        super .init(frame: frame)
        buttonCustom()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func buttonCustom() {
        backgroundColor = .systemGray
        layer.cornerRadius = 16
    }
    
   
    
}
