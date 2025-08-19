//
//  SecondViewController.swift
//  hw12
//
//  Created by Виктория  on 17.08.25.
//
import UIKit

class EditProfileViewController: UIViewController {
    
    weak var delegate: SetupInfoDelegate?
    
    private let nameTextField = UITextField()
    private let emailTextField = UITextField()
    private let numberTelTextField = UITextField()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Экран редактирования профиля"
        setupUI()
    }
    
    private func setupUI() {
        let backgroundImage = UIImageView(image: UIImage(named: "image2"))
        backgroundImage.contentMode = .scaleAspectFill
        backgroundImage.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backgroundImage)
        
        let infoTextFieldStack = UIStackView()
        infoTextFieldStack.axis = .vertical
        infoTextFieldStack.spacing = 20
        infoTextFieldStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(infoTextFieldStack)
        
        nameTextField.placeholder = "Имя"
        nameTextField.borderStyle = .roundedRect
        nameTextField.backgroundColor = .systemGray2
        nameTextField.tintColor = .white
        nameTextField.textColor = .white
        
        emailTextField.placeholder = "Email"
        emailTextField.borderStyle = .roundedRect
        emailTextField.backgroundColor = .systemGray2
        emailTextField.tintColor = .white
        emailTextField.textColor = .white
        
        numberTelTextField.placeholder = "Номер телефона"
        numberTelTextField.borderStyle = .roundedRect
        numberTelTextField.backgroundColor = .systemGray2
        numberTelTextField.tintColor = .white
        numberTelTextField.textColor = .white
        
        
        
        let saveButton = ButtomCustom()
        saveButton.setTitle("Сохранить", for: .normal)
        saveButton.addTarget(self, action: #selector(saveOnTapped), for: .touchUpInside)
        
        [nameTextField, emailTextField, numberTelTextField, UIView(), saveButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
            infoTextFieldStack.addArrangedSubview($0)
        }
        
        NSLayoutConstraint.activate([
            infoTextFieldStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 200),
            infoTextFieldStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            infoTextFieldStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            infoTextFieldStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40)
        ])
    }
    
    
    
    @objc private func saveOnTapped() {
        guard validateFields() else {
            return
        }
        delegate?.saveData(User(
            name: nameTextField.text ?? "",
            email: emailTextField.text ?? "",
            phone: numberTelTextField.text ?? ""
        ))
        
        navigationController?.popViewController(animated: true)
    }
    
    private func validateFields() -> Bool {
        guard let name = nameTextField.text, !name.isEmpty,
              name.rangeOfCharacter(from: CharacterSet.letters.inverted) == nil else {
            showAlert(message: "Введите имя (только буквы)")
            return false
        }
        
        if let email = emailTextField.text, email.isEmpty {
            showAlert(message: "Введите email")
            return false
        }
        
        guard let phone = numberTelTextField.text, !phone.isEmpty,
              phone.rangeOfCharacter(from: CharacterSet.decimalDigits.inverted) == nil else {
            showAlert(message: "Введите номер (только цифры)")
            return false
        }
        
        return true
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
}
