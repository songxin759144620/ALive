//
//  EmergencyContactViewController.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//

import SnapKit
import UIKit

class EmergencyContactViewController: BaseVC {
    // MARK: - UI组件

    // 图标容器
    private lazy var iconContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()

    // 图标
    private lazy var mainIcon: UIImageView = {
        let iv = UIImageView(image: UIImage(named: "bindMobile"))
        iv.contentMode = .scaleAspectFit
        return iv
    }()

    // 提示文字
    private lazy var tipLabel: UILabel = {
        let label = UILabel()
        label.text = "2日未确认，系统将在次日0时提醒您的紧急联系人"
        label.font = .systemFont(ofSize: 13)
        label.textColor = UIColor(rgbHex: 0x5D4798)
        label.textAlignment = .center
        label.numberOfLines = 2
        return label
    }()

    // 手机号输入容器
    private lazy var inputContainer: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(rgbHex: 0x3E3E55)
        view.layer.cornerRadius = 8
        return view
    }()

    // 区号标签
    private lazy var areaCodeLabel: UILabel = {
        let label = UILabel()
        label.text = "86 ▾"
        label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        label.textColor = .white
        return label
    }()

    // 手机号输入框
    private lazy var phoneTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "请输入手机号"
        tf.font = .systemFont(ofSize: 15)
        tf.textColor = .white
        tf.keyboardType = .phonePad
        return tf
    }()

    // 确认按钮
    private lazy var confirmButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("确认", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.backgroundColor = UIColor(rgbHex: 0x9E6DFB)
        btn.layer.cornerRadius = 8
        btn.addTarget(self, action: #selector(confirmAction), for: .touchUpInside)
        return btn
    }()
    
    // MARK: - 生命周期

    override func viewDidLoad() {
        super.viewDidLoad()
        // 设置导航栏标题
        setNavTitle("输入紧急联系人")
        // 初始化子视图
        setupSubviews()
        setupConstraints()
    }
    
    // MARK: - 初始化子视图

    override func setupSubviews() {
        view.addSubview(iconContainer)
        iconContainer.addSubview(mainIcon)
        view.addSubview(tipLabel)
        view.addSubview(inputContainer)
        inputContainer.addSubview(areaCodeLabel)
        inputContainer.addSubview(phoneTextField)
        inputContainer.addSubview(confirmButton)
    }
    
    // MARK: - SnapKit约束

    override func setupConstraints() {
        // 图标容器
        iconContainer.snp.makeConstraints { make in
            make.top.equalTo(customNavBar.snp.bottom).offset(40)
            make.centerX.equalToSuperview()
            make.size.equalTo(120)
        }
        // 图标
        mainIcon.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        // 提示文字
        tipLabel.snp.makeConstraints { make in
            make.top.equalTo(iconContainer.snp.bottom).offset(20)
            make.left.right.equalToSuperview().inset(40)
        }
        // 输入容器
        inputContainer.snp.makeConstraints { make in
            make.top.equalTo(tipLabel.snp.bottom).offset(40)
            make.left.right.equalToSuperview().inset(25)
            make.height.equalTo(44)
        }
        // 区号
        areaCodeLabel.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.width.equalTo(80)
            make.centerY.equalToSuperview()
        }
        // 输入框
        phoneTextField.snp.makeConstraints { make in
            make.left.equalTo(areaCodeLabel.snp.right).offset(10)
            make.right.equalToSuperview().offset(-90)
            make.top.bottom.equalToSuperview()
        }
        // 确认按钮
        confirmButton.snp.makeConstraints { make in
            make.top.right.bottom.equalToSuperview()
            make.width.equalTo(80)
        }
    }
    
    // MARK: - 事件处理

    @objc private func confirmAction() {
        guard let phone = phoneTextField.text, !phone.isEmpty else {
            showAlert(message: "请输入手机号")
            return
        }
        // 弹出成功弹窗
        let successSheet = EmergencySuccessSheetVC()
        successSheet.modalPresentationStyle = .overFullScreen
        present(successSheet, animated: false)
    }
}
