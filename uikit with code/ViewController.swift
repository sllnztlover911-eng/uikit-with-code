//
//  ViewController.swift
//  uikit with code
//
//  Created by Асылхан Дильназ on 14.03.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    lazy var TextField: UITextField = {
        let textfield = UITextField()
        textfield.borderStyle = .roundedRect
        textfield.keyboardType = .numberPad
        return textfield
    }()
    
    lazy var TextField2: UITextField = {
        let textfield = UITextField()
        textfield.borderStyle = .roundedRect
        textfield.keyboardType = .numberPad
        return textfield
    }()
    
    lazy var Label: UILabel = {
        let label = UILabel()
        label.text = "Hello World! 2"
        label.font = .systemFont(ofSize: 20)
        label.textAlignment = .center
        return label
    }()
    
    lazy var PlusButton: UIButton = {
        let button = UIButton ()
        button.setTitle("Plus", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .blue
        return button
    }()
    
    lazy var MinusButton: UIButton = {
        let button = UIButton ()
        button.setTitle("Minus", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .red
        return button
    }()
    
    lazy var MultiplyButton: UIButton = {
        let button = UIButton ()
        button.setTitle("Multiply", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .purple
        return button
    }()
    
    lazy var DivideButton: UIButton = {
        let button = UIButton ()
        button.setTitle("Divide", for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.layer.cornerRadius = 10
        button.backgroundColor = .green
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        view.backgroundColor = .white
        
        //        let label = UILabel()
        
        //        view.addSubview(label)
        
        //        label.text = "Hello World! 2"
        
        //        label.font = .systemFont(ofSize: 20)
        
        //label.frame = CGRect(x: 40, y: 200, width: 313, height: 24)
        
        //        label.textAlignment = .center
        
        //        label.translatesAutoresizingMaskIntoConstraints = false
        
        //        label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 150).isActive = true
        
        //       label.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 40).isActive = true
        
        //        view.safeAreaLayoutGuide.trailingAnchor.constraint(equalTo: label.trailingAnchor, constant: 40).isActive = true
        
        //        label.snp.makeConstraints { make in
        //            make.top.equalTo(view.safeAreaLayoutGuide).inset(100)
        //            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
        //            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        //        }
        setupUI()
    }
    
    func setupUI() {
        view.addSubview(TextField)
        view.addSubview(TextField2)
        view.addSubview(Label)
        view.addSubview(PlusButton)
        view.addSubview(MinusButton)
        view.addSubview(MultiplyButton)
        view.addSubview(DivideButton)
        Label.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(100)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        TextField.snp.makeConstraints { make in
            make.top.equalTo(Label.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        TextField2.snp.makeConstraints { make in
            make.top.equalTo(TextField.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        PlusButton.snp.makeConstraints { make in
            make.top.equalTo(TextField2.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        MinusButton.snp.makeConstraints { make in
            make.top.equalTo(PlusButton.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        MultiplyButton.snp.makeConstraints { make in
            make.top.equalTo(MinusButton.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        DivideButton.snp.makeConstraints { make in
            make.top.equalTo(MultiplyButton.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide).inset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide).inset(40)
        }
        
        PlusButton.addTarget(self, action: #selector(plus), for: .touchUpInside)
        MinusButton.addTarget(self, action: #selector(minus), for: .touchUpInside)
        MultiplyButton.addTarget(self, action: #selector(multiply), for: .touchUpInside)
        DivideButton.addTarget(self, action: #selector(divide), for: .touchUpInside)
    }
    
    @objc func plus() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! + Int(b)!
        Label.text = String(sum)
    }
    
    @objc func minus() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! - Int(b)!
        Label.text = String(sum)
    }
    
    @objc func multiply() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! * Int(b)!
        Label.text = String(sum)
    }
    
    @objc func divide() {
        let a = TextField.text!
        let b = TextField2.text!
        let sum = Int(a)! / Int(b)!
        Label.text = String(sum)
    }
}
