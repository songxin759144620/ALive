//
//  Untitled.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//

import UIKit
import SnapKit

class BaseSheetVC: UIViewController {
    // MARK: - 核心组件
    /// 弹窗容器（控制圆角、背景、动画）
    private lazy var sheetContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 16
        // 仅顶部两个角圆角，符合底部弹窗设计规范
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        // 轻微阴影提升层次感
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: -2)
        return view
    }()
    
    /// 内容容器（子类所有内容都添加到这个视图）
    let contentView = UIView()
    
    // MARK: - 生命周期
    override func viewDidLoad() {
        super.viewDidLoad()
        // 基础配置
        setupBaseConfig()
        // 初始化UI
        setupUI()
        // 设置约束
        setupConstraints()
        // 手势配置
        setupGesture()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // 弹出动画：从底部滑入
        sheetContainer.transform = CGAffineTransform(translationX: 0, y: UIScreen.main.bounds.height)
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.9, initialSpringVelocity: 0.8) {
            self.sheetContainer.transform = .identity
        }
    }
    
    // MARK: - 基础配置
    private func setupBaseConfig() {
        // 全屏透明背景（遮罩）
        view.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        // 弹窗展示方式：全屏覆盖（不影响底层VC）
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }
    
    // MARK: - UI初始化
    private func setupUI() {
        view.addSubview(sheetContainer)
        sheetContainer.addSubview(contentView)
    }
    
    // MARK: - SnapKit约束
    private func setupConstraints() {
        // 弹窗容器：贴底部、左右全屏，高度自适应内容（最小200）
        sheetContainer.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.top.greaterThanOrEqualToSuperview().offset(200)
        }
        
        // 内容容器：填充整个弹窗容器
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    // MARK: - 手势配置（点击遮罩关闭）
    private func setupGesture() {
        // 点击遮罩关闭弹窗
        let tapMask = UITapGestureRecognizer(target: self, action: #selector(dismissSheet))
        tapMask.delegate = self
        view.addGestureRecognizer(tapMask)
        
        // 可选：添加向下滑动关闭的手势（增强交互）
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        sheetContainer.addGestureRecognizer(panGesture)
    }
    
    // MARK: - 交互事件
    /// 关闭弹窗（带动画）
    @objc open func dismissSheet() {
        UIView.animate(withDuration: 0.25) {
            self.sheetContainer.transform = CGAffineTransform(translationX: 0, y: UIScreen.main.bounds.height)
            self.view.backgroundColor = .clear
        } completion: { _ in
            self.dismiss(animated: false)
        }
    }
    
    /// 处理滑动关闭手势
    @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
        let translation = gesture.translation(in: sheetContainer)
        // 仅允许向下滑动
        if translation.y > 0 {
            sheetContainer.transform = CGAffineTransform(translationX: 0, y: translation.y)
        }
        
        // 滑动结束：判断是否超过阈值，决定关闭或回弹
        if gesture.state == .ended {
            if translation.y > 80 { // 滑动距离超过80则关闭
                dismissSheet()
            } else { // 否则回弹到原位
                UIView.animate(withDuration: 0.2) {
                    self.sheetContainer.transform = .identity
                }
            }
        }
    }
}

// MARK: - 手势代理（避免点击弹窗内容触发遮罩关闭）
extension BaseSheetVC: UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        // 只有点击遮罩（view本身）时才触发关闭
        return touch.view === view
    }
}
