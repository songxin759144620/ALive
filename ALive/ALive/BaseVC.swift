//
//  BaseVC.swift
//  ALive
//
//  Created by songxin on 2026/1/14.
//


import UIKit
import SnapKit

class BaseVC: UIViewController {
    
    // MARK: - 自定义导航栏配置（子类可重写）
    /// 导航栏高度（默认44 + 状态栏高度）
    open var navBarHeight: CGFloat {
        let statusBarHeight = UIApplication.shared.windows.first?.windowScene?.statusBarManager?.statusBarFrame.height ?? 20
        return 44 + statusBarHeight
    }
    /// 导航栏背景色
    open var navBarBgColor: UIColor = UIColor(rgbHex: 0xDFE2EC)
    /// 导航栏标题颜色
    open var navTitleColor: UIColor = .black
    /// 导航栏标题字体
    open var navTitleFont: UIFont = .boldSystemFont(ofSize: 17)
    /// 是否显示返回按钮
    open var isShowBackButton: Bool = true
    
    // MARK: - 自定义导航栏组件
    /// 自定义导航栏容器
    lazy var customNavBar: UIView = {
        let view = UIView()
        view.layer.shadowColor = UIColor.lightGray.cgColor // 导航栏阴影（可选）
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: 1)
        return view
    }()
    /// 导航栏标题Label
    private lazy var navTitleLabel: UILabel = {
        let label = UILabel()
        label.textColor = navTitleColor
        label.font = navTitleFont
        label.textAlignment = .center
        return label
    }()
    /// 导航栏返回按钮
    private lazy var backButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        btn.setImage(UIImage(systemName: "chevron.left"), for: .highlighted)
        btn.tintColor = navTitleColor
        btn.addTarget(self, action: #selector(backAction), for: .touchUpInside)
        return btn
    }()
    
    // MARK: - 生命周期
    override func viewDidLoad() {
        super.viewDidLoad()
        // 隐藏系统导航栏
        navigationController?.setNavigationBarHidden(true, animated: false)
        view.backgroundColor = UIColor(rgbHex: 0xDFE2EC)
        // 基础配置
        setupBaseConfig()
        // 初始化自定义导航栏
        setupCustomNavBar()
        // 子类初始化子视图
        setupSubviews()
    }
    
    // MARK: - 基础配置
    private func setupBaseConfig() {
        view.backgroundColor = .white
        automaticallyAdjustsScrollViewInsets = false
    }
    
    // MARK: - 自定义导航栏初始化
    private func setupCustomNavBar() {
        // 添加导航栏到页面
        view.addSubview(customNavBar)
        // 导航栏约束（顶部贴屏幕，左右全屏，高度自定义）
        customNavBar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(navBarHeight)
        }
        
        // 添加标题Label
        customNavBar.addSubview(navTitleLabel)
        navTitleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
            make.height.equalTo(44)
            make.left.greaterThanOrEqualToSuperview().offset(60) // 避免被返回按钮遮挡
            make.right.lessThanOrEqualToSuperview().offset(-60)
        }
        
        // 添加返回按钮（需要显示时）
        if isShowBackButton && (navigationController?.viewControllers.count ?? 0 > 1) {
            customNavBar.addSubview(backButton)
            backButton.snp.makeConstraints { make in
                make.left.equalToSuperview().offset(15)
                make.bottom.equalToSuperview()
                make.size.equalTo(CGSize(width: 44, height: 44))
            }
        }
    }
    
    // MARK: - 对外暴露的方法（子类调用）
    /// 设置导航栏标题
    open func setNavTitle(_ title: String?) {
        navTitleLabel.text = title
    }
    
    /// 给导航栏右侧添加按钮
    open func addRightBarButton(_ button: UIButton) {
        customNavBar.addSubview(button)
        button.snp.makeConstraints { make in
            make.right.equalToSuperview().offset(-15)
            make.bottom.equalToSuperview()
            make.size.equalTo(CGSize(width: 44, height: 44))
        }
    }
    
    // MARK: - 子类可重写的方法
    open func setupSubviews() {}
    open func setupConstraints() {}
    
    // MARK: - 返回事件
    @objc open func backAction() {
        if navigationController?.viewControllers.count ?? 0 > 1 {
            navigationController?.popViewController(animated: true)
        } else {
            dismiss(animated: true)
        }
    }
    
    // MARK: - 通用工具方法（和之前一致）
    open func showAlert(title: String? = "提示",
                        message: String?,
                        confirmTitle: String = "确定",
                        confirmAction: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: confirmTitle, style: .default, handler: { _ in
            confirmAction?()
        }))
        present(alert, animated: true)
    }
    
    open func showLoading() {
        let loadingView = UIView()
        loadingView.tag = 9999
        loadingView.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        loadingView.layer.cornerRadius = 8
        
        let activityIndicator = UIActivityIndicatorView(style: .whiteLarge)
        activityIndicator.startAnimating()
        
        view.addSubview(loadingView)
        loadingView.addSubview(activityIndicator)
        
        loadingView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(100)
        }
        
        activityIndicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
    
    open func hideLoading() {
        view.viewWithTag(9999)?.removeFromSuperview()
    }
}
