//
//  QQGroupSheetVC.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//

import UIKit
import SnapKit

class QQGroupSheetVC: BaseSheetVC {
    // MARK: - UI组件
    // QQ图标
    private lazy var qqIcon: UIImageView = {
        let iv = UIImageView(image: UIImage(named: "icon-QQ 1"))
        return iv
    }()
    // 提示文字
    private lazy var tipLabel: UILabel = {
        let label = UILabel()
        label.text = "如有问题或意见请添加QQ群讨论"
        label.font = .systemFont(ofSize: 14)
        label.textColor = UIColor(rgbHex: 0x1c1721)
        label.textAlignment = .center
        return label
    }()
    // QQ群号
    private lazy var groupNumLabel: UILabel = {
        let label = UILabel()
        label.text = "657483910"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor(rgbHex: 0x9e6dfb)
        label.textAlignment = .center
        return label
    }()
    // 复制按钮
    private lazy var copyButton: ALGradientButton = {
        let btn = ALGradientButton(type: .custom)
        btn.setTitle("复制", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.addTarget(self, action: #selector(copyGroupNum), for: .touchUpInside)
        return btn
    }()
    
    // MARK: - 初始化内容
    override func viewDidLoad() {
        super.viewDidLoad()
        setupContent()
    }
    
    // 配置弹窗内容
    private func setupContent() {
        contentView.backgroundColor = .clear
        contentView.addSubview(qqIcon)
        contentView.addSubview(tipLabel)
        contentView.addSubview(groupNumLabel)
        contentView.addSubview(copyButton)
        
        // 约束配置（还原截图布局）
        qqIcon.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(30)
            make.centerX.equalToSuperview()
        }
        
        tipLabel.snp.makeConstraints { make in
            make.top.equalTo(qqIcon.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
            make.left.right.equalToSuperview().inset(20)
        }
        
        groupNumLabel.snp.makeConstraints { make in
            make.top.equalTo(tipLabel.snp.bottom).offset(10)
            make.centerX.equalToSuperview()
        }
        
        copyButton.snp.makeConstraints { make in
            make.top.equalTo(groupNumLabel.snp.bottom).offset(30)
            make.width.equalTo(270)
            make.height.equalTo(58)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().offset(-20)
        }
    }
    
    // 复制QQ群号到剪贴板
    @objc private func copyGroupNum() {
        UIPasteboard.general.string = "657483910"
        // 复制成功提示（可选）
        let alert = UIAlertController(title: nil, message: "已复制QQ群号", preferredStyle: .alert)
        present(alert, animated: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            alert.dismiss(animated: true)
        }
    }
}
