//
//  ViewController.swift
//  hw12
//
//  Created by Виктория  on 17.08.25.
//

import UIKit

class  ProfileViewController: UIViewController, SetupInfoDelegate {
   
    private let nameLabel = UILabel()
    private let emailLabel = UILabel()
    private let numberTelLabel = UILabel()
    
    
    func saveData(_ user: User) {
        nameLabel.text = user.name
        emailLabel.text = user.email
        numberTelLabel.text = user.phone
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Экран профиля"
        setupUI()
    
    }
    
    private func setupUI() {
        let backgroundImage = UIImageView(image: UIImage(named: "image1"))
        backgroundImage.contentMode = .scaleAspectFill
        backgroundImage.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backgroundImage)
        
        
        let infoStack = UIStackView()
        infoStack.axis = .vertical
        infoStack.spacing = 20
        infoStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(infoStack)
        
        nameLabel.text = "Виктория"
        nameLabel.backgroundColor = .systemGray2
        nameLabel.textColor = .white
        nameLabel.layer.masksToBounds = true
        nameLabel.layer.cornerRadius = 6
        
        emailLabel.text = "12345@gmail.com"
        emailLabel.backgroundColor = .systemGray2
        emailLabel.textColor = .white
        emailLabel.layer.masksToBounds = true
        emailLabel.layer.cornerRadius = 8
        
        numberTelLabel.text = "80291111111"
        numberTelLabel.backgroundColor = .systemGray2
        numberTelLabel.textColor = .white
        numberTelLabel.layer.masksToBounds = true
        numberTelLabel.layer.cornerRadius = 8
        
        let editButton = ButtomCustom()
        editButton.setTitle("Перейти к редактированию данных", for: .normal)
        editButton.addTarget(self, action: #selector(editOnTapped), for: .touchUpInside)
        
        [nameLabel, emailLabel, numberTelLabel, UIView(), editButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
            infoStack.addArrangedSubview($0)
        }
        
        NSLayoutConstraint.activate([
            infoStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 200),
            infoStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            infoStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            infoStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            
            
            nameLabel.heightAnchor.constraint(equalToConstant: 30),
            emailLabel.heightAnchor.constraint(equalToConstant: 30),
            numberTelLabel.heightAnchor.constraint(equalToConstant: 30),
        ])
        
    }
    @objc private func editOnTapped() {
        let nextVC = EditProfileViewController()
        nextVC.delegate = self
        navigationController?.pushViewController(nextVC, animated: true)
    }

}

