//
//  EmergencySuccessSheetVC.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//

import UIKit
import SnapKit

class EmergencySuccessSheetVC: BaseSheetVC {
    // MARK: - UI组件
    private lazy var successIcon: UIImageView = {
        let iv = UIImageView(image: UIImage(named: "bindSuccessIcon"))
        return iv
    }()
    
    private lazy var confirmButton: ALGradientButton = {
        let btn = ALGradientButton(type: .custom)
        btn.setTitle("好！", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.backgroundColor = UIColor(red: 130/255, green: 90/255, blue: 255/255, alpha: 1)
        btn.layer.cornerRadius = 22
        btn.addTarget(self, action: #selector(confirmAction), for: .touchUpInside)
        return btn
    }()
    
    // MARK: - 初始化内容
    override func viewDidLoad() {
        super.viewDidLoad()
        self.modalPresentationStyle = .overFullScreen
        setupContent()
    }
    
    private func setupContent() {
        // 所有内容添加到contentView（BaseSheetVC提供的容器）
        contentView.addSubview(successIcon)
        contentView.addSubview(confirmButton)
        
        // 约束配置（完全还原截图布局）
        successIcon.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(40)
            make.centerX.equalToSuperview()
        }
        
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(successIcon.snp.bottom).offset(40)
            make.height.equalTo(44)
            make.width.equalTo(270)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().offset(-20) // 底部留边
        }
    }
    
    // 点击“好！”关闭弹窗
    @objc private func confirmAction() {
        dismissSheet()
    }
}
